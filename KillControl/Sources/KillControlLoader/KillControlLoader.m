//
//  KillControlLoader.m
//  KillControl
//

#import <KillControlTweak.h>

__attribute__((constructor)) static void init() {
    [KillControlTweak setup];
}
