From: "Fedor G. Pikus" <pikus@pikus.net>
Subject: RE: Problem with SBP2 driver and Nikon LS-4000
In-Reply-To: <OLEAJILPACPICKCLJJHCEENHDFAA.jamesg@filanet.com>
Message-ID: <Pine.LNX.4.50.0212040859410.12204-100000@valinor.pikus.net>
References: <OLEAJILPACPICKCLJJHCEENHDFAA.jamesg@filanet.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec  4 09:08:03 2002
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: James Goodwin <jamesg@filanet.com>
Cc: bcollins@debian.org, "Linux1394-Devel@Lists. Sourceforge. Net" <linux1394-devel@lists.sourceforge.net>

Looks like Vuescan author disagrees with you.
If you believe that for those "some linux devices" you mentioned the 0x02 
ORing is needed even in the device inquiry command, may be you could make 
a module option to turn it off?

Thanks,
Fedor

> Date: Wed, 4 Dec 2002 06:34:34 EST
> From: EdHamrick@aol.com
> 
> They made an error.  The command that VueScan is sending to the
> scanner isn't the standard SCSI Inquiry command, but instead is
> a device-specific inquiry command.  The normal SCSI Inquiry
> command has a zero in the second byte, but the device-specific
> inquiry command has a non-zero second byte.
> 
> They should only do the special processing on the standard Inquiry
> command.
> 
> Note that Windows, Mac OS 9, and Mac OS X have no problem
> with the device-specific inquiry command.  This bug is only in
> the Linux sbp2 driver.
> 
> Regards,
> Ed Hamrick

On Tue, 3 Dec 2002, James Goodwin wrote:
> Hi Fedor,
> 
> My apologies for the delay in responding. Thanks for the complete problem
> report.
> 
> > I've ran into a problem with using the LS-4000 firewire scanner under
> > Linux: it does not recognize the slide feeder adapter. Vuescan'a author,
> > Ed Hamrick, looked at the problem, and concluded that it's a bug in SBP2.
> > Here is what he had to say about it:
> 
> Well, it might be better to fix this one in VueScan, rather than in the sbp2
> driver. Please see below for an explanation.
> 
> > > The problem appears to be a bug in the Linux sbp2 driver.
> > > There's an inquiry command that VueScan uses to ask the
> > > scanner for a key bit of info (the number of other inquiries that
> > > are available).  This inquiry is the line:
> > >
> > > INQUIRY                   12  1  0  0  4  0
> > >
> > > On Windows, it returns:
> > >
> > > 6  0  0 11 (this is correct)
> > >
> > > On Linux, it returns:
> > >
> > > 6  0  2 12 (when SF-200 attached)
> > > 6  0  2  2 (when SF-200 not attached)
> > >
> > > Both returns on Linux contain junk in the last two bytes, which is the
> > > problem.
> 
> Not really junk, but the sbp2 driver does touch the inquiry response data. A
> quick explanation of the returned inquiry data:
> 
> First byte = 6, which indicates a scanner device. So far so good.
> 
> Second byte = 0, removable media and device type modifier (also fine)
> 
> Third byte = 0 from the device, but 2 from the sbp2 driver, representing
> version information. The sbp2 driver OR's in 0x02 so that the inquiry
> response indicates that the device complies to the scsi standard. This is
> necessary because some sbp2 devices do not set this properly, which upsets
> the Linux scsi drivers (well, this is what's been reported by others).
> OR'ing in 0x02 should not cause a problem for the VueScan application (as it
> simply indicates compliance with the scsi standard).
> 
> Forth byte = 11 from the device, but 12 from the sbp2 driver, indicating
> support for async event notifications, terminate I/O process message, and
> specifying the response data format. The sbp2 OR's in 0x02 here, indicating
> that the response data format follows the scsi(2) standard. Again, this is
> necessary because (as reported by others) some devices do not set this
> properly, upsetting the Linux scsi drivers.
> 
> It appears that the Nikon scanner indicates presence of the SF-200 by
> setting a reserved bit (bit 4) in forth byte returned. I believe the VueScan
> application should only check bits 4 & 5 to determine if the slide feeder is
> attached. Instead, it's probably checking the whole byte, including the
> response data format.
> 
> Unfortunately, the sbp2 driver does touch returned inquiry data from a
> device (in the two places described above), in order to deal with some
> compatibility issues with certain shipping sbp2 devices. I'd prefer to leave
> this behavior as it is (although ugly), and see the fix in the VueScan
> application (which should be only testing proper bits in the returned
> inquiry data).
> 
> > I have kernel 2.4.19 with firewire drivers rev. 580 (I had problems
> > compiling newer releases with 2.4 kernels, and CVS log for sbp2 does not
> > show anything which jumped out at me as a possible fix, so I didn't try
> > very hard). If there are any new versions or patches which I
> > could try out
> > I would be happy to help with testing.
> 
> If you'd like to make a change to the sbp2 driver for testing purposes, take
> a look at the sbp2_check_sbp2_response() function in sbp2.c. You'll see a
> comment "Fix ansi revision and response data format." Go ahead and remove
> the two lines after this comment where we OR in 0x02 to bytes 2 and 3, and
> recompile. Your slide feeder should now be detected by VueScan.
> 
> Hope this helps,
> --James
> 
> 
> 

-- 
                                  Fedor G. Pikus
WWW: http://www.pikus.net/~pikus/



