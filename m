Message-ID: <3F161E86.6040606@goingware.com>
From: "Michael D. Crawford" <crawford@goingware.com>
MIME-Version: 1.0
Subject: PCILynx question
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 16 20:38:19 2003
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

How much is the PCILynx like the TI GPLynx2 (TSB12LV32) or TSB12LV01B chips?
I got to spend some time working with the GPLynx2 chip in an embedded device, 
and now I'm writing a driver (which I'm afraid won't be open source) for the 
TSB12LV01B.  The two chips I've worked with have some similarities but are 
different in many details.

I have some PCILynx devices - a Macintosh, and two Newer Technology CardBus 
cards - and as I've said before I'm interested to help out with PCILynx support, 
but haven't had an opportunity to do so yet.

I'm expecting to complete this embedded project this week, and take a vacation 
next week, then after that I should have time to help.  Someone already 
suggested I port the new isochronous code to pcilynx, which I should be able to do.

The embedded project I'm working on is a port of the Apple FireWire Reference 
Platform to Texas Instruments DSP/BIOS running on a DSP chip - just a special 
purpose microprocessor.  The Apple code comes with a driver for the GPLynx2, 
which comes on a board made by http://www.orsys.de/ which I used to do the 
initial work, but my client designed his actual board with a TSB12LV01B chip, 
which Apple's code doesn't support, so I'm getting to develop a driver from 
scratch, using a couple of the other drivers as examples.

Best,

Mike
-- 
Michael D. Crawford
GoingWare Inc. - Expert Software Development and Consulting
http://www.goingware.com
crawford@goingware.com

   Tilting at Windmills for a Better Tomorrow.

     "I give you this one rule of conduct. Do what you will, but speak
      out always. Be shunned, be hated, be ridiculed, be scared,
      be in doubt, but don't be gagged."
      -- John J. Chapman, "Make a Bonfire of Your Reputations"
         http://www.goingware.com/reputation/




