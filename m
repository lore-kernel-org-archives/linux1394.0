Message-ID: <408D2D48.6070104@key.net>
From: Travis Griggs <tgriggs@key.net>
MIME-Version: 1.0
Subject: Re: Which functions to use for iso transfers?
References: <20040424230638.65552.qmail@web40912.mail.yahoo.com>
In-Reply-To: <20040424230638.65552.qmail@web40912.mail.yahoo.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr 26 08:41:20 2004
Content-Type: text/plain;
	charset="us-ascii";
	format="flowed"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 <linux1394-devel@lists.sourceforge.net>

Anders Andersson wrote:
> I'm trying to read a isochronous data stream from a
> 400 Mbit/s device. It fails in a way that makes me
> confused about which functions from libraw1394 to use.
> 
> The device do produce isochronous data. The data can
> be read with another linux tool, and I can
> successfully retrieve the device's GUID. Hence no
> "simple error, e.g. comms, cables etc.). The fault
> must be in my code. I'm using B, (see below) and the
> program fails on raw1394_iso_recv_init() with
> "Inappropriate ioctl for device" as does
> raw1394_iso_recv_start() if I ignore the former error
> and continue.
> 
> Which are the "correct" functions to use for reading
> isochronous data in libraw1394? I'm using Linux 2.4.20
> and libraw1394 0.10.0.
> 
> Should I use (A)
> 
>         raw1394_set_iso_handler()
>         raw1394_start_iso_rcv()
>         raw1394_loop_iterate()
> 
> or (B)
> 
>         raw1394_iso_recv_init()
>         raw1394_iso_recv_start()
>         raw1394_loop_iterate()
> ?
> 
> B seems to be part of the "new ISO API" mentioned in
> the libraw1394 sources. Is that the same as "rawiso"
> which only works with Linux 2.6.x? Or does B's
> presence in libraw134-0.10.0.tar imply successful
> backport and that it indeed works with Linux 2.4.x (x
> may be large)? The docs are ...unclear... on this
> subject.  :-)

You want (B). (A) is the old/original interface. I think it's left in 
there for historical/bwcompat/archeological reasons. At one time, there 
were libraries which used it, but I can't imagine those haven't been 
purged by now. It'd be nice to jettison the old stuff :)

As for you "innapropriate ioctl" problem, how do you create your handle? 
I know that the "old" methods was rather involved, now days I just use:

raw1394_new_handle_on_port()

Also, do you have the right permissions on your /dev/raw1394 file?

-- 
Travis Griggs
Objologist
Key Technology
Achille's Heel?!?! What about "Goliath's Forehead"

-----------------------------------------
This email message is intended only for the addressee(s) and contains information that may be confidential to and/or copyrighted by Key Technology.  If you are not the intended recipient, please notify the sender by reply email and immediately delete this email.  Use, disclosure or reproduction of this email by anyone other than the intended recipient(s) is strictly prohibited.  Any views expressed in the email are those of the individual sender unless the sender expressly states them to be the views of Key Technology.  No representation is made that this email or any attachments are free of viruses.  Virus scanning is recommended and is the responsibility of the recipient.




