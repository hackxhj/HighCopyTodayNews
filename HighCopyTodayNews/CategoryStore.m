//
//  CategoryStore.m
//  HighCopyTodayNews
//

#import "CategoryStore.h"
#import "CategoryTitleModel.h"
#import <YYModel/YYModel.h>

@interface CategoryStore ()
@property (nonatomic, copy) NSString *filePath;
@end

@implementation CategoryStore

- (instancetype)initWithName:(NSString *)name {
    if (self = [super init]) {
        NSURL *support = [[NSFileManager defaultManager] URLForDirectory:NSApplicationSupportDirectory
                                                                inDomain:NSUserDomainMask
                                                       appropriateForURL:nil
                                                                  create:YES
                                                                   error:nil];
        NSString *directory = [support.path stringByAppendingPathComponent:@"ToDayDB"];
        [[NSFileManager defaultManager] createDirectoryAtPath:directory withIntermediateDirectories:YES attributes:nil error:nil];
        _filePath = [directory stringByAppendingPathComponent:[name stringByAppendingPathExtension:@"json"]];
    }
    return self;
}

- (NSArray<CategoryTitleModel *> *)loadCategoriesWithLimit:(NSUInteger)limit {
    NSData *data = [NSData dataWithContentsOfFile:self.filePath];
    if (data.length == 0) {
        return @[];
    }
    NSArray<CategoryTitleModel *> *all = [NSArray yy_modelArrayWithClass:[CategoryTitleModel class] json:data];
    if (all.count > limit) {
        return [all subarrayWithRange:NSMakeRange(0, limit)];
    }
    return all ?: @[];
}

- (BOOL)saveCategories:(NSArray<CategoryTitleModel *> *)categories {
    NSData *data = [categories yy_modelToJSONData];
    if (data == nil) {
        return NO;
    }
    return [data writeToFile:self.filePath atomically:YES];
}

@end
