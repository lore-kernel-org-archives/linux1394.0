Message-ID: <49B105F0.3040609@s5r6.in-berlin.de>
Date: Fri, 06 Mar 2009 12:16:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: license statement in exported kernel header
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kristian Hoegsberg <krh@bitplanet.net>
Cc: linux1394-devel@lists.sourceforge.net, David Moore <dcm@acm.org>

Hi Kristian,

<linux/firewire-cdev.h> contains a note that it is licensed under GPL v2
or later.  Yet the header is surely meant to be included by programs
with arbitrary licenses.  Furthermore, the libdc1394 project prefers to
carry a copy of this header in their own source distribution.  libdc1394
is licensed under LGPL v2.1.

How do we clarify this?  Perhaps simply remove the license statement
(but keep the copyright line of course)?
-- 
Stefan Richter
-=====-==--= --== --==-
http://arcgraph.de/sr/



