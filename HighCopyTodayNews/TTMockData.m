//
//  TTMockData.m
//  HighCopyTodayNews
//

#import "TTMockData.h"
#import "Const.h"

@implementation TTMockData

+ (BOOL)isForced {
    return [[NSUserDefaults standardUserDefaults] boolForKey:@"TTUseMockData"];
}

+ (BOOL)isUsableResponse:(id)responseObject {
    if (![responseObject isKindOfClass:[NSDictionary class]]) {
        return NO;
    }
    NSDictionary *dic = responseObject;
    id data = dic[@"data"];
    if ([dic[@"message"] isEqual:@"success"]) {
        // The feed and category endpoints answer "success" with an empty list when the API is gone.
        if ([data isKindOfClass:[NSArray class]] || [data isKindOfClass:[NSDictionary class]]) {
            return [data count] > 0;
        }
        return data != nil && ![data isKindOfClass:[NSNull class]];
    }
    // Endpoints that answer with err_no/user_cards/content instead of message/data.
    if ([dic[@"err_no"] respondsToSelector:@selector(integerValue)] && [dic[@"err_no"] integerValue] == 0) {
        return dic[@"user_cards"] != nil || dic[@"content"] != nil || dic[@"data"] != nil || dic.count > 1;
    }
    return NO;
}

+ (NSString *)fileNameForSubURL:(NSString *)subURL parameters:(NSDictionary *)parameters {
    if ([subURL containsString:TTCategoryTitlesURL]) return @"category_titles";
    if ([subURL containsString:TTCategoryExtra]) return @"category_extra";
    if ([subURL containsString:TTCategoryRecommend]) return @"user_recommend";
    if ([subURL containsString:TTGetFeedNews]) {
        return [parameters[@"category"] isEqual:@"关注"] ? @"feed_follow" : @"feed_news";
    }
    if ([subURL containsString:TTGetWeiboContent]) return @"weibo_content";
    if ([subURL containsString:@"tab_comments"]) return @"comments";
    if ([subURL containsString:TTZangWeibo] || [subURL containsString:TTFocusonUser] || [subURL containsString:TTUnFocusonUser]) {
        return @"ok";
    }
    return nil;
}

+ (id)mockResponseForSubURL:(NSString *)subURL parameters:(NSDictionary *)parameters {
    NSString *name = [self fileNameForSubURL:subURL parameters:parameters];
    if (name == nil) {
        return nil;
    }
    NSString *path = [[NSBundle mainBundle] pathForResource:name ofType:@"json" inDirectory:@"MockData"];
    NSData *data = path ? [NSData dataWithContentsOfFile:path] : nil;
    if (data == nil) {
        return nil;
    }
    NSMutableDictionary *response = [NSJSONSerialization JSONObjectWithData:data options:NSJSONReadingMutableContainers error:nil];
    if (![response isKindOfClass:[NSMutableDictionary class]]) {
        return nil;
    }
    NSLog(@"[TTMockData] using bundled offline data: %@.json", name);

    if ([name hasPrefix:@"feed_"]) {
        [self convertFeedResponse:response];
    } else if ([name isEqualToString:@"comments"]) {
        for (NSMutableDictionary *item in response[@"data"]) {
            NSMutableDictionary *comment = item[@"comment"];
            comment[@"create_time"] = @([self timestampMinutesAgo:[comment[@"minutes_ago"] doubleValue]]);
        }
    }
    return response;
}

+ (long long)timestampMinutesAgo:(double)minutes {
    return (long long)([[NSDate date] timeIntervalSince1970] - minutes * 60);
}

/// The feed endpoint returns each item as a JSON *string* in "content"; recreate that shape and make
/// the timestamps relative to now so the cells show "5 minutes ago" etc.
+ (void)convertFeedResponse:(NSMutableDictionary *)response {
    NSMutableArray *converted = [NSMutableArray array];
    for (NSMutableDictionary *item in response[@"data"]) {
        long long stamp = [self timestampMinutesAgo:[item[@"minutes_ago"] doubleValue]];
        item[@"publish_time"] = @(stamp);
        item[@"create_time"] = @(stamp);
        NSData *json = [NSJSONSerialization dataWithJSONObject:item options:0 error:nil];
        NSString *content = [[NSString alloc] initWithData:json encoding:NSUTF8StringEncoding];
        [converted addObject:@{@"content": content ?: @"{}", @"code": @"0"}];
    }
    response[@"data"] = converted;
}

@end
