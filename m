From: John Nagle <nagle@animats.com>
Subject: Isochronous resource manager interoperability
Message-id: <3E65ACB7.5070209@animats.com>
MIME-version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Mar  4 23:46:17 2003
Content-type: text/plain; charset="us-ascii"; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

   I've been implementing an IEEE-1394 driver for QNX,
and I'm looking at how some things were done in the
Linux driver.  So I'd appreciate advice on the following
subjects:

   1.	Is the current Linux support for isochronous
	channel allocation working correctly for both
	the case where the channel requester is the
	IRM and when some other node is the IRM?
	I've read the discussions on the mailing list,
	but it wasn't clear if all the problems were
	finally resolved.

   2.	Have any problems been observed when the
	IRM is a Windows 2000 machine?  I have
	a Win2K machine, a QNX machine, and two
	cameras on the same bus, and when I
	let the Windows machine start up a camera,
	it appears to use isochronous channel 0,
	but clears bit 63 of the CHANNELS_AVAILABLE
	register.  Is Windows doing something wrong
	here?  If Windows is backwards, things will, of
	course, work fine in all-Windows environments,
	but may clash with other systems.
	(Then again, I may be doing something wrong.)

   			John Nagle
			Animats




