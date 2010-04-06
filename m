Message-ID: <4BBADAA1.9050508@s5r6.in-berlin.de>
Date: Tue, 06 Apr 2010 08:54:25 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: cdev: check ioctl command fields
References: <4BBAD1BC.2070100@ladisch.de>
In-Reply-To: <4BBAD1BC.2070100@ladisch.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Clemens Ladisch <clemens@ladisch.de>
Cc: linux1394-devel@lists.sourceforge.net

Clemens Ladisch wrote:
> Check that the ioctl command fields have exactly those values that we
> expect.  This protects not only against unintentional wrong buffer sizes
> but also against attempts to read from the kernel stack.
[...]
> +static const struct {
> +	int (*handler)(struct client *, union ioctl_arg *);
> +	unsigned int cmd;
> +} ioctl_list[] = {
> +	{ ioctl_get_info, 		FW_CDEV_IOC_GET_INFO },

This is unnecessary because it only duplicates the relationship between
array entry and array index,

	command_nr handled by ioctl_handlers[i]() == i
	with i == _IOC_NR(cmd).

IOW we ensure that each handler gets to see the right command at compile
time, and don't have to anymore at run time.

There is also no problem with buffer sizes because dispatch_ioctl()
always allocates as large a buffer from the stack as the largest
possible FW_CDEV_IOC_ argument could require.

The only bug that could happen here is that somebody edits
ioctl_handler[] and introduces a mistake in the order of array items. To
guard against such editorial mistakes, the coding of ioctl_handler[]
could be changed to

/* must not be sparsely populated */
static int (* const ioctl_handlers[])(.....) = {
	[_IOC_NR(FW_CDEV_IOC_GET_INFO)] = ioctl_get_info,
	[_IOC_NR(FW_CDEV_IOC_SEND_REQUEST)] = ioctl_send_request,
	.....,
};

(Not tested, I don't know if the _IOC_NR macro is valid there.  Also,
it's hard to say whether this is an actual improvement.)

Regarding potential information leak from the kernel stack:  Somebody
should look at all copy_to_user callers and check that they don't copy
any uninitialized values.  (Hmm, wouldn't gcc already warn about that?
Maybe not because it had to look beyond the current function scope to
figure this out.)
-- 
Stefan Richter
-=====-==-=- -=-- --==-
http://arcgraph.de/sr/



