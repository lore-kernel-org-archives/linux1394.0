Message-ID: <1062232120.3f506038a3d7b@webmail.cheapnet.it>
From: mauri@pop.cheapnet.it
Subject: libcam1394: multiple cameras problem
References: <1061492166.3f4515c60b09e@webmail.cheapnet.it> <20030822.103529.88471845.yosimoto@limu.is.kyushu-u.ac.jp> <1061547370.3f45ed6a7f8cb@webmail.cheapnet.it> <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>
In-Reply-To: <20030827.185219.78706460.yosimoto@limu.is.kyushu-u.ac.jp>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Aug 30 01:30:02 2003
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hiromasa YOSHIMOTO <yosimoto@limu.is.kyushu-u.ac.jp>
Cc: linux1394-devel@lists.sourceforge.net

Dear Mr. Yoshimoto,

I think I have found news bugs on the latest version libcam1394-0.1.8rc1.

Using two cameras I've not been able to grab frames (-O option) or to use the 
live window (-D option).

As you can see below, when I ask to libcam1394 to grab a frame it stalls. I 
have had to stop the software, after waiting 

for about 10 seconds, by pressing CRTL-Z.

Asking for the live window opens up the window but the content is all black.

linux:~ # cam1394 -I
 camera id: 412316860765 ch: 0 320x240 YUV(4:2:2)@30fps 100Mbps
 camera id: 416611827721 ch: 0 320x240 YUV(4:2:2)@30fps 100Mbps
linux:~ # cam1394 -S all
linux:~ # cam1394 -O --filename=test1.ppm 412316860765

[1]+  Stopped                 cam1394 -O --filename=test1.ppm 412316860765
linux:~ # cam1394 -O --filename=test1.ppm 416611827721

[2]+  Stopped                 cam1394 -O --filename=test1.ppm 416611827721

Is there any patch to apply?

Other request: how can I check the version of libcam1394 installed on my 
system?

Waiting for your reply,
Regards,
Alex



