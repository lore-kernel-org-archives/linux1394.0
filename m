Date: Sun, 7 Dec 2008 12:00:08 +0100
Subject: Re: libraw1394-2.0.1?
Message-ID: <20081207110008.GB2348@ltw.loris.tv>
References: <20081201212732.GH2348@ltw.loris.tv>
	<27dd34e60812011331q21debf98occce635059ecf6b2@mail.gmail.com>
	<20081201213914.GI2348@ltw.loris.tv>
	<27dd34e60812011459w13379762qa14d030816b7598d@mail.gmail.com>
	<20081202012742.GL2348@ltw.loris.tv>
	<27dd34e60812062321m33f98369m7ed67a416d347d5@mail.gmail.com>
	<493BA5D2.9040105@s5r6.in-berlin.de>
MIME-Version: 1.0
In-Reply-To: <493BA5D2.9040105@s5r6.in-berlin.de>
From: adi@drcomp.erfurt.thur.de (Adrian Knoth)
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>, Dan Dennedy <dan@dennedy.org>

On Sun, Dec 07, 2008 at 11:30:42AM +0100, Stefan Richter wrote:

> >>   - raw1394_read_cycle_timer() cannot be called before iso_xmit_init()
> >>     due to missing handle->iso.fd (fd for ioctl).
> > I am looking into it this weekend. I do not see why it can not use
> > handle->local_fd instead of handle->iso.fd. local_id is available upon
> > successfully acquiring a handle.
> Sounds plausible.

I think so, too.

I will test the fix on Monday night (CET). (I guess it shouldn't be more
than handle->local_fd instead of handle->iso.fd in fw_read_cycle_timer?)


diff --git a/src/fw-iso.c b/src/fw-iso.c
index 1022ebf..a696ba1 100644
--- a/src/fw-iso.c
+++ b/src/fw-iso.c
@@ -539,7 +539,7 @@ int fw_read_cycle_timer(fw_handle_t handle,
 	int err;
 	struct fw_cdev_get_cycle_timer ctr = { 0 };
 
-	err = ioctl(handle->iso.fd, FW_CDEV_IOC_GET_CYCLE_TIMER, &ctr);
+	err = ioctl(handle->local_fd, FW_CDEV_IOC_GET_CYCLE_TIMER, &ctr);
 	if (!err) {
 		*cycle_timer = ctr.cycle_timer;
 		*local_time  = ctr.local_time;


Let's see if I can find out more about the "iterating handlers" problem
afterwards.


Cheerio

-- 
mail: adi@thur.de  	http://adi.thur.de	PGP/GPG: key via keyserver

Mit leerem Kopf nickt es sich leichter.



