Subject: running dma failed because node ID is not valid
From: Dan Dennedy <dan@dennedy.org>
Message-Id: <1061925058.9329.252.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Aug 26 12:31:51 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net, MIGUEL GALVES <ra992237@ic.unicamp.br>

I do not know why you receive this error message. Perhaps someone else
knows.

-----Forwarded Message-----
Subject: Re: libdc1394
Date: 26 Aug 2003 12:32:14 -0300

Hello Dan,

I'm having some problems to use
libdc1394 in a linux distro we made here.

Our distro is base on kernel 2.4.18, with
rtlinux 3.1 patch, and is running on a PC104
pentium 3.

When I try to run grab_gray_image,
it prints a message saying that no cameras where
found. 
I made a program that does not check if cameras are
available or not. It just try to setup
firs node on the bus, and ohci1394 driver
is printing the message 
"running dma failed because node ID is not valid"

Do you have any idea why this is happenning ?

I used the same hardware setup running
connectiva linux and it worke fine.

Thanks

Miguel






