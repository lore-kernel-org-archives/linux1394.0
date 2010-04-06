Date: Tue, 6 Apr 2010 23:01:44 +0200 (CEST)
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH] firewire: cdev: check ioctl command fields
In-Reply-To: <4BBB8851.6000509@s5r6.in-berlin.de>
Message-ID: <tkrat.0047dfa7530926c0@s5r6.in-berlin.de>
References: <4BBAD1BC.2070100@ladisch.de> <4BBADAA1.9050508@s5r6.in-berlin.de>
	<4BBAF7EE.5000804@ladisch.de> <4BBB8851.6000509@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: TEXT/PLAIN; CHARSET=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: INLINE
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

On  6 Apr, Stefan Richter wrote:
> Clemens Ladisch wrote:
>>>> +static const struct {
>>>> +	int (*handler)(struct client *, union ioctl_arg *);
>>>> +	unsigned int cmd;
>>>> +} ioctl_list[] = {
> 
> Minor nit:  Is there a simple way to do it without the extra 21x4...21x8
> bytes text?
> 
> Major nit:
> 
>>>> @@ -1355,8 +1358,8 @@ static int dispatch_ioctl(struct client 
>>>>  	if (fw_device_is_shutdown(client->device))
>>>>  		return -ENODEV;
>>>>  
>>>> -	if (_IOC_TYPE(cmd) != '#' ||
>>>> -	    _IOC_NR(cmd) >= ARRAY_SIZE(ioctl_handlers))
>>>> +	if (_IOC_NR(cmd) >= ARRAY_SIZE(ioctl_list) ||
>>>> +	    ioctl_list[_IOC_NR(cmd)].cmd != cmd)
>>>>  		return -EINVAL;
>>>>  
>>>>  	if (_IOC_DIR(cmd) & _IOC_WRITE) {
> 
> This is too strict in case of 32bit userland on 64bit kernel. Userland's
> 32bit compiler may have a different idea of a sizeof(xyz) than the 64bit
> compiler that produced the kernel.  For example, sizeof(struct struct
> fw_cdev_get_info) is 36 on i586 and 40 on amd64.


How about the following?  I would like it most though if we could detect
already in open() whether a client is malicious. :-)


Subject: firewire: cdev: fix information leak

A userspace client got to see uninitialized stack-allocated memory if it
specified a _IOC_READ type of ioctl and an argument size larger than
expected by firewire-core's ioctl handlers (but not larger than the
core's union ioctl_arg).

One way to fix this would be strict checking of argument size (and
possibly direction) vs. command number.  However, we then need a lookup
table, and we need to allow for slight size deviations in case of 32bit
userland on 64bit kernel.

Instead, simply always initialize as much of the buffer to 0 as was
requested by the client as out-argument size.  Alas this adds a bit of
runtime overhead to each and every _IOR or _IOWR ioctl for the memset.
The only _IOR/_IOWR in a somewhat hot path is FW_CDEV_IOC_QUEUE_ISO
though, which now got a runtime overhead of memset(&buffer, 0, 24).

Reported-by: Clemens Ladisch <clemens@ladisch.de>
Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
---
 drivers/firewire/core-cdev.c |   18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

Index: b/drivers/firewire/core-cdev.c
===================================================================
--- a/drivers/firewire/core-cdev.c
+++ b/drivers/firewire/core-cdev.c
@@ -1346,41 +1346,43 @@ static int (* const ioctl_handlers[])(st
 static int dispatch_ioctl(struct client *client,
 			  unsigned int cmd, void __user *arg)
 {
 	union ioctl_arg buffer;
 	int ret;
 
 	if (fw_device_is_shutdown(client->device))
 		return -ENODEV;
 
 	if (_IOC_TYPE(cmd) != '#' ||
 	    _IOC_NR(cmd) >= ARRAY_SIZE(ioctl_handlers))
 		return -EINVAL;
 
-	if (_IOC_DIR(cmd) & _IOC_WRITE) {
-		if (_IOC_SIZE(cmd) > sizeof(buffer) ||
-		    copy_from_user(&buffer, arg, _IOC_SIZE(cmd)))
+	if (_IOC_SIZE(cmd) > sizeof(buffer))
+		return -EFAULT;
+
+	if (_IOC_DIR(cmd) & _IOC_READ)
+		memset(&buffer, 0, _IOC_SIZE(cmd));
+
+	if (_IOC_DIR(cmd) & _IOC_WRITE)
+		if (copy_from_user(&buffer, arg, _IOC_SIZE(cmd)))
 			return -EFAULT;
-	}
 
 	ret = ioctl_handlers[_IOC_NR(cmd)](client, &buffer);
 	if (ret < 0)
 		return ret;
 
-	if (_IOC_DIR(cmd) & _IOC_READ) {
-		if (_IOC_SIZE(cmd) > sizeof(buffer) ||
-		    copy_to_user(arg, &buffer, _IOC_SIZE(cmd)))
+	if (_IOC_DIR(cmd) & _IOC_READ)
+		if (copy_to_user(arg, &buffer, _IOC_SIZE(cmd)))
 			return -EFAULT;
-	}
 
 	return ret;
 }
 
 static long fw_device_op_ioctl(struct file *file,
 			       unsigned int cmd, unsigned long arg)
 {
 	return dispatch_ioctl(file->private_data, cmd, (void __user *)arg);
 }
 
 #ifdef CONFIG_COMPAT
 static long fw_device_op_compat_ioctl(struct file *file,
 				      unsigned int cmd, unsigned long arg)


-- 
Stefan Richter
-=====-==-=- -=-- --==-
http://arcgraph.de/sr/




