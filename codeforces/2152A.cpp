// Saved from practise/main.cpp
// Saved at: 2025-10-16 14:51:19
// Source: /mnt/c/Users/Vinit Keshri/Documents/code/CP/cp/practise/main.cpp

#include <bits/stdc++.h>
using namespace std;

// Common typedefs
typedef long long ll;
typedef vector<int> vi;
typedef vector<ll> vll;
typedef pair<int, int> pii;
typedef pair<ll, ll> pll;
typedef vector<pii> vpii;
typedef vector<pll> vpll;
typedef vector<vi> vvi;
typedef vector<vll> vvll;

// Common macros
#define all(x) (x).begin(), (x).end()
#define sz(x) ((int)(x).size())
#define pb push_back

// Constants
const int MOD = 1e9 + 7;
const int INF = 1e9;
const ll LINF = 1e18;
const double PI = acos(-1.0);
const double EPS = 1e-9;


// 9 9 3 2 4 4 8 5 3
//     is same as solving
// 2 3 3 4 4 5 8 9 9
//     is same as solving
// 2 3 4 5 8 9

// soln : 

// 2 3 4 5 8 9 -> target
// 0 0 0 0 0 0 -> init

// 1 1 1 1 1 1 (inc 9-8)
// 0 0 0 0 0 1 (smash others)

// 3 3 3 3 3 4 (inc 8-5)
// 0 0 0 0 3 4

// 1 1 1 1 4 5
// 0 0 0 1 4 5

// 1 1 1 2 5 6
// 0 0 1 2 5 6

// 1 1 2 3 6 7
// 0 2 3 4 6 7

// 2 3 4 5 8 9 (inc by 2)

// total operations are 2*m - 1




void solve() {
    // Implement the solution for each test case here
    int n;
    cin>>n;

    vi v;
    set<int> s;
    for (int i=0;i<n;i++){
        int x;
        cin >> x;
        s.insert(x);
    }

    cout<< 2*s.size()-1 <<endl;

    return;
}


int main() {
    ios::sync_with_stdio(false);
    cin.tie(nullptr);

    // Input number of testcases
    int n;
    cin >> n;

    while (n--) {
        solve();
    }

    return 0;
}

