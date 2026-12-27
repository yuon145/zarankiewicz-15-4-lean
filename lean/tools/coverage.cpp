// Independent C++20 validator of coverage for Phase 10.
// ./coverage Z15_Phase10/ten/paths.cert Z15_Phase10/ten/all.txt
// Both inputs untrusted. No code or headers from the project.
// In each 14-by-11 block a set bit means an absent one. Pick the least
// sequence over all row and column orderings, with row key (popcount,-mask).
// Thus rows are sorted by key. Columns (bit 10 first) are descending
// as vectors of zero-indicators: exchanging any inverted pair would give
// a better row at the first difference. Equal rows/columns are allowed.
#include <algorithm>
#include <array>
#include <bit>
#include <cstdint>
#include <fstream>
#include <iostream>
#include <sstream>
#include <stdexcept>
#include <vector>
using namespace std;
constexpr int R=14, C=11;
int pc(unsigned x) {return popcount(x);}
int key(unsigned x) {return pc(x)*(1<<C)-int(x);}
void require(bool q,const string &s) { if(!q) throw runtime_error(s); }
vector<int> fields(const string& s){
    istringstream ss(s);
    vector<int> v;
    for(int a;ss>>a;) v.push_back(a);
    require(ss.eof() && !v.empty(),"bad list of integers");
    return v;
}
struct Check {
  ifstream cert, endpoints;
  array<unsigned,R> a{};
  uint64_t attempts=0,nodes=0,dropped=0,leaves=0,n94=0,n95=0;
  Check(const char* p,const char* q):cert(p),endpoints(q){require(cert.good() && endpoints.good(),"input");}
  // Rejected prefixes require an explicit strictly better ordering.
  // Sort the integer column images of the proposed row prefix. Unused
  // rows may be appended arbitrarily after that first strict improvement.
  bool descend(int n) {
    string s;
    require(bool(getline(cert,s)),"missing branch");
    if(s==".") return true;
    auto v=fields(s);
    require(int(v.size())<=n,"row count in witness");
    unsigned seen=0;
    array<unsigned,C> image{};
    for (int i:v) {
       require(i>=0 && i<n && !(seen>>i & 1u),"not a row injection");
       seen |= 1u << i;
       for(int j=0;j<C;j++) image[j]=2*image[j]+((a[i]>>j)&1u);
    }
    // Sorting these integers enacts one common column permutation.
    sort(image.rbegin(),image.rend());
    for (int i=0;i<int(v.size());i++){
       unsigned b=0;
       for(unsigned col:image) b=2*b+((col>>(int(v.size())-1-i))&1u);
       if(key(b)!=key(a[i])){
          require(key(b)<key(a[i]),"witness makes the prefix worse");
          ++dropped;
          return false;
       }
    }
    throw runtime_error("non-strict witness");
  }
  void endpoint(int weight){
    string s;
    require(bool(getline(endpoints,s)),"missing endpoint");
    auto v=fields(s);
    require(v.size()==R,"endpoint length");
    for(int i=0;i<R;i++) require(int(a[i])==v[i],"wrong endpoint or order");
    ++leaves; n94+=weight==94; n95+=weight==95;
  }
  // No inherited row pool or incremental tie mask. Enumerate each next
  // row from scratch. Recompute column multiplicities and all pair
  // unions of earlier rows. Allow reusing the current row.
  void scan(int n) {
    ++nodes;
    array<unsigned,C> words{};
    int sum=0;
    for(int i=0;i<n;i++){
       sum+=pc(a[i]);
       for(int j=0;j<C;j++) words[j]=2*words[j]+((a[i]>>j)&1u);
    }
    unsigned must=0, ban=0;
    for(int j=0;j<C;j++){
       int missing=pc(words[j]);
       require(missing<=6,"column upper");
       if(missing+R-n<2)return;
       if(missing+R-n==2)must |= 1u<<j;
       if(missing==6)ban |= 1u<<j;
    }
    if(n==R){require(sum<=60,"sum");endpoint(R*C-sum);return;}
    const int first=n?pc(a[n-1]):1;
    const int last=min(6,(60-sum)/(R-n));
    for(int b=first;b<=last;b++){
       for(int x=(n && b==first?int(a[n-1]):(1<<C)-1);x>0;x--){
          if(pc(x)!=b || (x&must)!=must || (x&ban))continue;
          ++attempts;
          if(!possible(n,x,words))continue;
          a[n]=x;
          if(descend(n+1))scan(n+1);
       }
    }
  }
  bool possible(int n,unsigned x,const array<unsigned,C>& word) {
    for(int j=1;j<C;j++){
       if(2*word[j]+((x>>j)&1u)<2*word[j-1]+((x>>(j-1))&1u))return false;
    }
    for(int i=0;i<n;i++){
       if(pc(a[i]|x)<5)return false;
       for(int j=0;j<i;j++)if(pc(a[j]|a[i]|x)<8)return false;
    }
    return true;
  }
  void run(){
    scan(0);
    string s;
    require(!getline(cert,s) && cert.eof(),"surplus certificate");
    require(!getline(endpoints,s) && endpoints.eof(),"surplus endpoints");
    cout<<"Row trials after weight and column frequency checks: "<<attempts<<"\n";
    cout<<"Retained prefixes (root incl.): "<<nodes<<"\nStrict improvements witnessed: "<<dropped<<"\n";
    cout<<"Endpoints: "<<leaves<<"\nT=94: "<<n94<<"\nT=95: "<<n95<<"\nother: "<<leaves-n94-n95<<"\n";
    cout<<"PASS. Coverage subject to stated block constraints.\n";
  }
};
int main(int argc,char**argv){
  if(argc!=3)return 2;
  try{Check(argv[1],argv[2]).run();return 0;}
  catch(const exception& e){cerr<<"REJECT: "<<e.what()<<"\n";return 1;}
}

