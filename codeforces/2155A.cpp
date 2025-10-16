// Saved from practise/main.cpp
// Saved at: 2025-10-16 14:09:47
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

void solve() {
    // Implement the solution for each test case here
    int n; 
    cin >> n;

    //Brute force : 

    // int losers = n/2 + n%2;
    // int winners = n/2;
    // int ans = n/2 + n%2;

    // while(winners > 1 || losers > 1){
    //     while(winners > 1){
    //         ans += winners/2;
    //         losers+= winners/2;
    //         winners = winners / 2 + winners % 2;
    //     }
    //     while(losers > 1){
    //         ans += losers/2;
    //         losers = losers - losers/2;
    //     }
    // }

    // best

    cout << 2*n - 2 <<endl;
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

