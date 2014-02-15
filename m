From: Peter Hurley <peter@hurleysoftware.com>
Subject: Re: Race condition between fw_device_init/fw_device_shutdown
Date: Sat, 15 Feb 2014 08:58:16 -0500
Message-Id: <1392472696-7027-1-git-send-email-peter@hurleysoftware.com>
In-Reply-To: <20140215005432.48f78593@stein>
References: <20140215005432.48f78593@stein>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On 02/14/2014 06:54 PM, Stefan Richter wrote:> On Feb 14 Peter Hurley wrote:
>> I disagree that the workqueue subsystem guarantees one and only one
>> execution context per work if the work is recycled (ie., the work function
>> is changed at some point after the work is first queued).
> 
> Well, if that's the case, a fundamental assumption in fw-core's and
> fw-sbp2's way of using workqueues goes out the window indeed.  Could be
> fixed rather easily though.

Hi Stefan,

Below is a test driver (worktest.ko) which shows that a recycled work
can run concurrently with itself.

The test driver:
1. sets the work function to 'fw_device_shutdown'
2. schedules that work
3. starts the 'recycle' delayed work

4. when 'recycle' runs,
5.   the work is recycled to 'fw_device_update'
6.   schedules that work

7. when 'fw_device_update' runs,
8.   a diagnostic is printed

This is the output on my 3.14-rc1 dev machine:
  Feb 15 08:28:09 thor kernel: [ 5493.860752] [worktest] fw_device_shutdown running
  Feb 15 08:28:09 thor kernel: [ 5493.864059] [worktest] queued fw_device_update
  Feb 15 08:28:09 thor kernel: [ 5493.864066] [worktest] fw_device_update concurrent

Regards,
Peter Hurley

--- %< ---

--- /dev/null	2014-02-15 06:56:51.577559256 -0500
+++ Makefile	2014-02-15 08:31:05.768379326 -0500
@@ -0,0 +1,14 @@
+obj-m := worktest.o
+
+# Out-of-tree make
+KDIR ?= /usr/src/linux-headers-`uname -r`
+
+default:
+	$(MAKE) -C $(KDIR) M=$$PWD
+
+clean:
+	$(MAKE) -C $(KDIR) M=$$PWD clean
+
+install:
+	$(MAKE) -C $(KDIR) M=$$PWD modules_install
+	depmod -a
--- /dev/null	2014-02-15 06:56:51.577559256 -0500
+++ worktest.c	2014-02-15 08:32:53.736384341 -0500
@@ -0,0 +1,88 @@
+/*
+ * Test driver
+ *
+ *   Q. Can a single work run concurrently if the work is recycled
+ *	(ie., the work function is changed after the work has been
+ *	scheduled) ?
+ *
+ *   Test
+ *	make
+ *	sudo make install
+ *	sudo modprobe worktest
+ *	sudo modprobe -r worktest
+ *
+ *   Output from 3.14-rc1:
+ *	Feb 15 08:28:09 thor kernel: [ 5493.860752] [worktest] fw_device_shutdown running
+ *	Feb 15 08:28:09 thor kernel: [ 5493.864059] [worktest] queued fw_device_update
+ *	Feb 15 08:28:09 thor kernel: [ 5493.864066] [worktest] fw_device_update concurrent
+ */
+
+#define pr_fmt(fmt) "[" KBUILD_MODNAME "] " fmt
+
+#include <linux/kernel.h>
+#include <linux/module.h>
+#include <linux/workqueue.h>
+#include <linux/completion.h>
+#include <linux/atomic.h>
+
+static struct work_struct work;
+static struct delayed_work recycle;
+static struct completion exit_shutdown;
+
+#define RUNNING		1
+#define DISABLE		3
+unsigned long flags;
+
+static void fw_device_shutdown(struct work_struct *work)
+{
+	set_bit(RUNNING, &flags);
+	pr_notice("fw_device_shutdown running\n");
+	wait_for_completion(&exit_shutdown);
+	clear_bit(RUNNING, &flags);
+}
+
+static void fw_device_update(struct work_struct *work)
+{
+	if (test_bit(RUNNING, &flags))
+		pr_notice("fw_device_update concurrent\n");
+	else
+		pr_notice("fw_device_update not concurrent\n");
+	complete_all(&exit_shutdown);
+}
+
+static void recycle_work(struct work_struct *ignored)
+{
+	if (!test_bit(DISABLE, &flags)) {
+		PREPARE_WORK(&work, fw_device_update);
+		if (!schedule_work(&work))
+			pr_notice("fw_device_update already queued?\n");
+		else
+			pr_notice("queued fw_device_update\n");
+	}
+}
+
+static int __init worktest_init(void)
+{
+	init_completion(&exit_shutdown);
+	INIT_WORK(&work, fw_device_shutdown);
+	INIT_DELAYED_WORK(&recycle, recycle_work);
+	schedule_work(&work);
+	schedule_delayed_work(&recycle, 1);
+
+	return 0;
+}
+
+static void __exit worktest_exit(void)
+{
+	set_bit(DISABLE, &flags);
+	complete_all(&exit_shutdown);
+	cancel_delayed_work_sync(&recycle);
+	flush_work(&work);
+}
+
+module_init(worktest_init);
+module_exit(worktest_exit);
+
+MODULE_AUTHOR("Peter Hurley (peter@hurleysoftware.com)");
+MODULE_DESCRIPTION("Worktest Driver");
+MODULE_LICENSE("GPL");



