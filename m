Message-ID: <5b45756a0608141057s6c00d7cfu388d9d342c5e936d@mail.gmail.com>
Date: Mon, 14 Aug 2006 19:57:05 +0200
From: "Hani Mustafa" <hani.mustafa@gmail.com>
Subject: Open for adoption: orphan sbp2_target
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Folks,

I had finished writing an sbp2_target implementation in the linux
kernel a year or so ago and was hoping I could get the time to polish
it, but it got stuck in a vicious procrastination loop.

The implementation worked fine with a usb-storage device (as it
appears as a SCSI device) against windows/linux/mac, but otherwise
panics the kernel when it is a real SCSI controller. Probably
something wrong with the way I acquire and post CDB's to the SCSI
device.

In anycase, if anyone has the motivation to toss this project from the
ears into a working module, you are more than welcome to contact me
directly.

Cheers!

~Hani Mustafa



