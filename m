From: Martin Drab <drab@kepler.fjfi.cvut.cz>
Subject: Re: ViPower VP-9009 FireWire to IDE cable recognition error
In-Reply-To: <Pine.LNX.4.60.0511130103350.29430@kepler.fjfi.cvut.cz>
Message-ID: <Pine.LNX.4.60.0511132047350.24011@kepler.fjfi.cvut.cz>
References: <Pine.LNX.4.60.0511130103350.29430@kepler.fjfi.cvut.cz>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Nov 13 11:55:01 2005
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,

so now the controller and linux recognize the disk, but I'm getting lots 
of messages like this:

...
[  325.375546] sd 2:0:0:0:
[  325.375548]         command: Read (10): 28 00 00 00 09 3f 00 00 f8 00
[  325.375691] ieee1394: sbp2: aborting sbp2 command
...

and the disk is VERY SLOW. Perhaps some other tuning of the controller 
would be necessary?

Martin



