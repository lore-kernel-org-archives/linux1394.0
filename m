Subject: Re: IEEE 1394 LINUX AUDIO SUPPORT
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <NIBBKGGHIEHCOIFNMOLPKEGJCBAA.manoj.s@jasmin-infotech.com>
References: <NIBBKGGHIEHCOIFNMOLPKEGJCBAA.manoj.s@jasmin-infotech.com>
Message-Id: <1098159413.2547.57.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 18 21:15:08 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Manoj S <manoj.s@jasmin-infotech.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

Hi,
We are trying to keep protocol-level code like IEC 61883 out of kernel
drivers. Pick a Linux distribution to install that is not too old. It
should have kernel 2.4.22 or newer (preferrably newer) or a 2.6 kernel.
Then, make sure you have loaded the ieee1394, ohci1394 (or pcilynx), and
raw1394 drivers. Next, download and compile libraw1394 and libiec61883.
libiec61883 is our new, second generation developments, so you must get
these from our source code repository. Here are links to downloads:
http://www.linux1394.org/viewcvs/libraw1394/trunk.tar.gz?view=tar

http://www.linux1394.org/viewcvs/libiec61883/trunk.tar.gz?view=tar

libiec61883 does implement part 6, AMDTP, and it comes with an example
program.

On Mon, 2004-10-18 at 18:14 +0530, Manoj S wrote:
> Sir,
> 
>     My name is manoj.Right know i have been given a task of writing drivers
> for IEEE 1394.We are solely concentrating on PUMPING AUDIO THROUGH IEEE
> 1394(IEC 61833-6).My application looks similar to the one which is available
> in the attached JPG.I have a IEEE 1394 node in my AVR board.I have to
> receive streams through a IEEE 1394 dvd player(pioneer Elite DV-59AVi)AND
> SEND IT TO MY DECODER WHICH WILL DECODE IT.I don't have any prior experience
> in device drivers.So only through this project i can learn it.I was looking
> for some support and i came through your website.I know nothing about linux
> too.But i think i can install linux and start working on it immediately.So,
> sir will it be possible for you to guide me in understanding how to
> intilalize a IEEE 1394 NODE AND START DECODING AUDIO STREAMS(IEC  61833-6
> PROTOCOL) in linux so that i can correlate it with my own hardware system.I
> know iam troubling you.But Idon't have anyother resources to look
> for.Looking for your reply.
> 
> Best regards,
> manoj.s
> 
> Jasmin Infotech Pvt. Ltd.
> No. 141, Old Mahabalipuram Road, II Floor,
> Kottivakkam, Chennai - 600 041
> Tel.:91-44-24483483 Fax: 91-44-24483485
> 
> ******************************************Disclaimer*********************
> 
> Information contained in this E-MAIL being proprietary to Jasmin Infotech
> Pvt. Ltd.
> is 'privileged' and 'confidential' and intended for use only by the
> individual or entity
> to which it is addressed. You are notified that any use, copying or
> dissemination of
> the information contained in the E-MAIL in any manner whatsoever is strictly
> prohibited.
> 
> **********************************************************************




