Message-ID: <40746E86.2040408@ict.tuwien.ac.at>
From: Manfred Weihs <weihs@ict.tuwien.ac.at>
MIME-Version: 1.0
Subject: announcement: new versions of mpeg2ts1394dec and 1394commander
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr  7 14:12:11 2004
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 devel <linux1394-devel@lists.sourceforge.net>, Linux1394-user <linux1394-user@lists.sourceforge.net>

Today I created a new release of mpeg2ts1394dec (version 0.3). This 
program receives MPEG-2 transport streams from an IEEE 1394 bus 
according to IEC 61883-4 (since release 0.2 using the rawiso API). It 
can decode one audio and video stream and present them on the local 
sound card and on the local display.
The main new features of this release:
- upgrade to libmpeg2 0.4.0
- added --enable-fix-window configure option to create a fix video window
- scale video to window size using Xv (in the fix window)

I also released a new version of 1394commander (0.1.1). This version 
only includes a minor bugfix (avoiding an error message, when signals 
are received).

Both are available at http://www.ict.tuwien.ac.at/ieee1394/opensource.html.

Manfred



