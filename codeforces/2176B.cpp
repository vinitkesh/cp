// Saved from practise/main.cpp
// Saved at: 2026-02-18 03:01:45
// Source: /mnt/c/Users/Vinit Keshri/Documents/code/CP/cp/practise/main.cpp

#include <iostream>
#include <vector>
#include <string>
#include <utility>
#include <algorithm>
#include <cmath>
#include <limits>
#include <set>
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

void solve() {
    // Implement the solution for each test case here

    int l,a,b;
    cin >> l >> a >> b;

    a = a%l;
    b%=l;

    int n = 1;
    
    set<int> unique_pos;

    int ans = a;

    while(unique_pos.find(a) == unique_pos.end()) {
        unique_pos.insert(a);
        ans = max(ans, a);
        a = (a+b)%l;
        n++;
    }
    cout << ans << endl;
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

