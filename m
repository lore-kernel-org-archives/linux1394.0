From: bugzilla-daemon@bugzilla.kernel.org
Subject: [Bug 60171] New: firewire camera - DMA ring buffer being read/played
	twice in YUV422 mode
Message-ID: <bug-60171-52301@https.bugzilla.kernel.org/>
MIME-Version: 1.0
Date: Wed, 26 Jun 2013 19:01:37 +0000 (UTC)
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

https://bugzilla.kernel.org/show_bug.cgi?id=60171

           Summary: firewire camera - DMA ring buffer being read/played
                    twice in YUV422 mode
           Product: Drivers
           Version: 2.5
    Kernel Version: 3.9.7, 3.9.6
          Platform: All
        OS/Version: Linux
              Tree: Mainline
            Status: NEW
          Severity: normal
          Priority: P1
         Component: IEEE1394
        AssignedTo: drivers_ieee1394@kernel-bugs.osdl.org
        ReportedBy: stepan.salenikovich@gmail.com
        Regression: Yes


Overview:
Using a firewire camera (Imagingsource DFK 41BF02.h) and Coriander (or other
software using the 'libdc1394' library) to get images (video) from the camera.
This camera has two pixel modes - MONO8 and YUV422.  The issue is that in the
YUV422 colour mode the DMA ring buffer seems to get read twice. That is, the
video is played twice. The period of repetition depends on the size of the 'DMA
ring buffer' which can be set in Coriander.  The problem does not occur in the
MONO8 colour mode.

I am using Arch  Linux and encountered the issue under kernel 3.9.7 and 3.9.6. 
Arch Linux also has a 'linux-lts' package with kernel 3.0.83.  The issue goes
away if I use kernel 3.0.83.

Hardware:
F/W: VIA FireWire (IEEE 1394) driven by firewire_ohci
CPU: Intel Core i3-2105
M/B: Intel DH77DF
Camera: Imagingsource DFK 41BF02.h

Steps to Reproduce:
0) Install libraw1394 and Coriander and make sure you have 'video' group
permissions.
1) Plug in firewire (non DV) camera.
2) Launch Coriander and go to 'Services' tab
3) Set the format to YUV422
4) Click the 'Display' button so that the camera view window appears.

Actual Result:
Delayed video from camera with playback at a faster speed and the video
repeating once every X number of frames, where X seems to be the DMA ring
buffer size which can be set in Coriander

Expected Result:
Near real time video display from the camera, same as in the Mono 8bpp mode,
but in colour.

Additional notes:
Before trying an older kernel, I also tried downgrading the various libraries
and packages involved (libdc1394, libraw1394, Coriander, camwire) and that did
not solve the issue under kernel 3.9.7/6.

-- 
Configure bugmail: https://bugzilla.kernel.org/userprefs.cgi?tab=email
------- You are receiving this mail because: -------
You are watching the assignee of the bug.



