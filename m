Subject: Re: [SVN-Commits] rev 1239 - trunk
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <41CC512F.6090700@s5r6.in-berlin.de>
References: <E1CcD7N-0006au-Md@bristol.swissdisk.com>
	 <41CB6383.6010300@s5r6.in-berlin.de>
	 <1103854707.3839.9.camel@kino.dennedy.org>
	 <41CBEEFF.5070505@s5r6.in-berlin.de>  <41CC512F.6090700@s5r6.in-berlin.de>
Message-Id: <1103909741.5033.20.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Dec 24 09:46:02 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Fri, 2004-12-24 at 18:26 +0100, Stefan Richter wrote:
> init_raw1394() is executed until and including
> 
> 	ret = devfs_mk_cdev(MKDEV(
> 		IEEE1394_MAJOR, IEEE1394_MINOR_BLOCK_RAW1394 * 16),
> 		S_IFCHR | S_IRUSR | S_IWUSR, RAW1394_DEVICE_NAME);
> 	if (ret)
> 		goto out_class;
> 
> ret is -17 here, which appears to be -EEXIST, "file exists".

Now I see the problem by looking at
svn diff -r1238:1239 raw1394.c

We used to ignore the return value, and I added a check to make it
"better." Hmm. I can ignore just EEXIST or ignore all as before. Please
test and confirm this by removing the "ret = "





