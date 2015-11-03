Mime-Version: 1.0
Date: Tue, 3 Nov 2015 05:15:26 -0800
Message-ID: <40DC885909C.00000050magnusla@inbox.com>
From: Magnus La <magnusla@inbox.com>
Subject: Sending a doorbell
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

I have a firewire storage device that I'm talking to using SCSI commands wi=
th ioctl(fd, SG_IO, ...). This works fine and everything is as I would expe=
ct it to be. However, for certain commands to stick I also need to send a d=
oorbell.

Google was kind enough to provide me with an answer, I just need to write t=
o the 32-bit field that lies 0x10 bytes after the fetch agent address.

So, what's the fetch agent address?
That seems to be something that you can get after you've logging in to the =
device, and the firewire-sbp2 driver would seem like a good start for that =
(or, since the sbp2 driver already logs in when the drive is attached, is t=
here any way to make it send a doorbell on my behalf?).

But I'm not sure how I would go about using firewire-sbp2 from userspace. I=
've played around with rawlib1394, maybe that can be used to manually log i=
n? But at that point I kind of got lost and got the impression that I was o=
n the wrong track. Or if there is simpler way to go about it if one only wa=
nts to send a doorbell.=20

Greatly appreciate any pointers.

Regards,

Magnus

____________________________________________________________
Share photos & screenshots in seconds...
TRY FREE IM TOOLPACK at http://www.imtoolpack.com/default.aspx?rc=3Dif1
Works in all emails, instant messengers, blogs, forums and social networks.





