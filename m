Message-ID: <41CC512F.6090700@s5r6.in-berlin.de>
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Reply-To: linux1394-devel@lists.sourceforge.net
MIME-Version: 1.0
Subject: Re: [SVN-Commits] rev 1239 - trunk
References: <E1CcD7N-0006au-Md@bristol.swissdisk.com>	 <41CB6383.6010300@s5r6.in-berlin.de> <1103854707.3839.9.camel@kino.dennedy.org> <41CBEEFF.5070505@s5r6.in-berlin.de>
In-Reply-To: <41CBEEFF.5070505@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 09:26:01 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: dan@dennedy.org

I wrote:
> There is a log message from devfs, something like "cannot append to
> parent", but I am not sure right now whether it appears always or only
> sometimes.

I tested again with rev 1240 in 2.6.10-rc3. (As I mentioned, rev 1239 
fails too.) The message seems to appear on every attempt to load raw1394:
Dec 24 18:13:07 shuttle kernel: devfs_mk_dev: could not append to parent 
for raw1394

 > /dev/raw1394 exists,

crw-------    1 root     root     171,   0 Dez 24 17:26 /dev/raw1394

 > it is just that the "...initialized" message is missing and that
 > raw1394 is not present in the kernel afterwards,

init_raw1394() is executed until and including

	ret = devfs_mk_cdev(MKDEV(
		IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16),
		S_IFCHR | S_IRUSR | S_IWUSR, RAW1394_DEVICE_NAME);
	if (ret)
		goto out_class;

ret is -17 here, which appears to be -EEXIST, "file exists".
-- 
Stefan Richter
-=====-=-=-- ==-- ==---
http://arcgraph.de/sr/



