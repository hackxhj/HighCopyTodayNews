# HighCopyTodayNews
iOS高仿今日头条6.2.6

###登录的用户是临时游客用户 大家可以任意测试

###抓取的接口 和实现的 其他的看效果图  剩下功能和界面 后期有时间慢慢更新上
```objc
extern NSString *const TTCategoryTitlesURL;              // 获取导航分类
extern NSString *const TTCategoryExtra;                 //获取导航标题 扩展
extern NSString *const TTCategoryRecommend;             //获得推荐的关注列表
extern NSString *const TTSearchSuggest;                 //搜索建议
extern NSString *const TTFocusonUser;                   //关注某人
extern NSString *const TTUnFocusonUser;                 //取消关注某人
extern NSString *const TTGetFeedNews;                   //取feed数据
extern NSString *const TTZangWeibo;                     //点赞某条微博
extern NSString *const TTGetWeiboContent;               //获取微博内容的正文数据
                                    //获取评论的用户列表
 ```           

### pod第三方
```objc
pod 'Masonry', '~> 1.0.2'
pod 'SDWebImage', '~>3.8'
pod 'MBProgressHUD', '~> 1.0.0'
pod 'AFNetworking','~> 4.0'
pod 'IQKeyboardManager','~> 4.0.9'
pod 'YZDisplayViewController','~>1.0.6'
pod 'YYModel'
pod 'MJRefresh'
pod 'UITableView+FDTemplateLayoutCell'
pod 'YYText'
```

## 构建说明 / Build notes

Requirements: Xcode 15+ (verified with Xcode 27), iOS 15+ simulator or device, CocoaPods.

```bash
pod install
open HighCopyTodayNews.xcworkspace
# or from the command line:
xcodebuild build -workspace HighCopyTodayNews.xcworkspace -scheme HighCopyTodayNews \
  -destination 'platform=iOS Simulator,name=iPhone 17' CODE_SIGNING_ALLOWED=NO
```

Changes needed to build on current toolchains:

- Deployment target raised to iOS 15 (the minimum current Xcode supports); the Podfile `post_install` hook raises it for all pods too.
- **WCDB was removed.** WCDB 1.0 no longer compiles with the current C++ standard library, and it was only used to cache two small channel lists, which now live in a JSON file (`CategoryStore`).
- AFNetworking was upgraded to 4.0 and the Podfile patches its private `<netinet6/in6.h>` import, which current SDKs reject.
- The app now uses the UIScene lifecycle (`SceneDelegate`), which current iOS requires.
- The status bar height is read from the window scene so the top bar fits notch / Dynamic Island devices.

## 接口已失效 / The original API is gone

This project was written against the Toutiao 6.2.6 app's private API (`lf.snssdk.com`). It is not a public API, it has changed or been shut down since 2017, and several requests no longer return data (see [#8](https://github.com/hackxhj/HighCopyTodayNews/issues/8)).

So that the app is still useful as a UI demo, every request now **falls back to bundled sample data** (`HighCopyTodayNews/MockData/*.json`) when it fails or returns an empty result. The samples are clearly labelled "离线示例" ("offline sample") and the item times are relative to the current time.

To always use the sample data without touching the network, add the launch arguments `-TTUseMockData YES` in the Xcode scheme (Edit Scheme ▸ Run ▸ Arguments), or:

```bash
xcrun simctl launch booted com.hack.HighCopyTodayNews -TTUseMockData YES
```

The mock lookup lives in `TTMockData.m`; request/response shapes are the ones the models in this repo expect.

![snapshot](https://raw.githubusercontent.com/hackxhj/HighCopyTodayNews/master/img/mm.gif)

 <img src="https://raw.githubusercontent.com/hackxhj/HighCopyTodayNews/master/img/1.jpg" alt="show" title="show">
 <img src="https://raw.githubusercontent.com/hackxhj/HighCopyTodayNews/master/img/2.jpg" alt="show" title="show">
 <img src="https://raw.githubusercontent.com/hackxhj/HighCopyTodayNews/master/img/3.jpg" alt="show" title="show">
 <img src="https://raw.githubusercontent.com/hackxhj/HighCopyTodayNews/master/img/4.jpg" alt="show" title="show">

