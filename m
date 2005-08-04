Message-ID: <B24387D33D980A478A2BE113479D3D4644D203@SERVER-FILE-4>
From: =?iso-8859-1?Q?H=E4nel_Matthias?= <mhaenel@baumeroptronic.de>
Subject: RE: sbp2 and gap count
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  4 23:01:15 2005
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: 'Stefan Richter' <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Hi Stefan,

> a few days ago I noticed another phenomenon about the elusive "aborting
> sbp2 command" glitch. I moved a large amount of small to medium sized
> files to a FireWire disk and these messages began to appear repeatedly.
> (The SBP-2 devices in my possession nearly never show "aborting sbp2
> command"s.) I don't know why but I lowered the gap count from 63 to 5
> and the messages stopped immediately. It stopped too promptly to be mere
> coincidence.

Actually, this behaviour of the linux-ieee1394 causes a performance lack. 
I began to implement a gap count optimization according IEEE1394a. When I 
am not that bussy anymore I'll try to put my user space implementation into
ieee1394.c . As you originally wrote, this will siginficantly increase the 
speed of spb2 and any other async receive (
http://marc.theaimsgroup.com/?l=linux1394-devel&m=109106278731947&w=2 ). The
first implementation will be implemented 
as a table lookup and then I'll try to do a real arbitration gap measuring
that
will enhance everything a little bit.

best regards
Matthias




