From: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: Re: ViPower VP-9009 FireWire to IDE cable recognition error
In-Reply-To: <437CD10C.3040006@s5r6.in-berlin.de>
Message-ID: <Pine.LNX.4.60.0511251927180.22799@kepler.fjfi.cvut.cz>
References: <Pine.LNX.4.60.0511130103350.29430@kepler.fjfi.cvut.cz>
 <Pine.LNX.4.60.0511132047350.24011@kepler.fjfi.cvut.cz> <437CD10C.3040006@s5r6.in-berlin.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Nov 25 10:32:01 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net

On Thu, 17 Nov 2005, Stefan Richter wrote:

> Martin Drab wrote on 2005-11-13:
> > so now the controller and linux recognize the disk, but I'm getting lots of
> > messages like this:
> > 
> > ...
> > [  325.375546] sd 2:0:0:0:
> > [  325.375548]         command: Read (10): 28 00 00 00 09 3f 00 00 f8 00
> > [  325.375691] ieee1394: sbp2: aborting sbp2 command
> > ...
> > 
> > and the disk is VERY SLOW. Perhaps some other tuning of the controller would
> > be necessary?
> 
> Try the workarounds mentioned in the FAQ at www.linux1394.org.
> 
> There is probably an old bug in sbp2 but we were not yet able to identify it.
> I will start looking into it during the winter.

OK.

Strange is, that it doesn't allways act like this. In fact when I 
tried it again few days later, it seemed to work. It seems as if it was 
just initialized incorrectly the first time or something. But I haven't 
used it after the last try anymore, yet, so I can't say how often this 
problem happens.

Martin



