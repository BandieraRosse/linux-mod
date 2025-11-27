#include <linux/init.h>
#include <linux/module.h>
#include <linux/kernel.h>

// 模块加载函数
static int __init hello_init(void)
{
    printk(KERN_INFO "Hello, World! Kernel module loaded.\n");
    return 0;
}

// 模块卸载函数
static void __exit hello_exit(void)
{
    printk(KERN_INFO "Goodbye, World! Kernel module unloaded.\n");
}

// 注册模块加载和卸载函数
module_init(hello_init);
module_exit(hello_exit);

// 模块信息
MODULE_LICENSE("GPL");
MODULE_AUTHOR("Your Name");
MODULE_DESCRIPTION("A simple example Linux module");
MODULE_VERSION("0.1");