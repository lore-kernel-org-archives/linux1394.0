Mime-Version: 1.0 (Apple Message framework v619)
Message-Id: <0657FDEE-17DC-11D9-A0C5-003065DBFE3C@monsterbot.com>
From: john Galloway <jrg@monsterbot.com>
Subject: anyone have ohphone Linux directly using a 1394 camera?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Oct  6 14:12:05 2004
Content-Type: text/plain; charset=US-ASCII; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: openh323@openh323.org, linux1394-devel@lists.sourceforge.net

When I try to get my firewire (iSight) camera connected
to ohphone by making it look like a v4l device ala:

iSight -> dc1394_vloopback -> /dev/video0
/dev/video0 -> vloopback.ko -> /dev/video1
/dev/video1 -> v4l app (xawtv ohphone etc)

dc1394_vloopback only works in pipe mode (i.e. I assume
mmap mode is just not coded) and with a 388x244 window
(I'd really like 640x480) its so unstable that its
not really useful.  The image being received on the linux
side (sent by ohphoneX MacOS X with another iSight) is fine.
If only I get make it work that well in the other direction.

So I am tying the more direct approach of building ohphone
to access the firewire device directly (which I only recently
realized was supported, oops).  Has anyone gotten this working?

I followed the instructions on this page
http://www.rmatsumoto.org/camera/dc1394-ohphone.html
to compile Pwlib and ohphone to do include 1394 access
and the build seemed to go fine, but so far the result
is not working.  If I try to --videotransmit on the linux
end with --videodevice /dev/video1394/0  I get

./ohphone: relocation error: ./ohphone: undefined symbol: 
_ZN23PVideoInput1394DcDevice19GetInputDeviceNamesEv

which is some symbol!.

This is with
kernel 2.6.8.1
libdc1394 1.0.0
libraw1394-0.10.1
Pwlib 1.5.2
ohphone 1.4.1
open323 1.12.2

If anyone has gotten this to work I'd appreciate knowing
what versions of the libs etc you are using (maybe libdc1394-1.0.0
is now ahead of the older open323?  or..??).

thanks in advance.
  -jrg




