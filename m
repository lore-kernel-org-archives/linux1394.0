From: Brent Casavant <bcasavan@sgi.com>
Reply-To: Brent Casavant <bcasavan@sgi.com>
Subject: Re: ISO receive drops first packet
In-Reply-To: <20060327185648.U72605@chenjesu.americas.sgi.com>
Message-ID: <20060327193622.R72605@chenjesu.americas.sgi.com>
References: <20060327185648.U72605@chenjesu.americas.sgi.com>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Mar 27 17:40:18 2006
Content-Type: TEXT/PLAIN; charset=US-ASCII
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

On Mon, 27 Mar 2006, Brent Casavant wrote:

> To be clear, the following packet sequence seems to cause incorrect
> behavior:
> 
> 	Packet	Sync set?	Receive handler invoked?
> 	1	Yes		No
> 	2	No		Yes
> 	3	No		Yes
> 	...	...		...

Oh, I forgot to mention, and to be clear, the following sequence also
appears to cause incorrect behavor:

 	Packet	Sync set?	Receive handler invoked?
	...	Yes		No
	0	Yes		No
 	1	Yes		No
 	2	No		Yes
 	3	No		Yes
 	...	...		...

And finally, if it matters, this is using OHCI host controllers.  From lspci:

01:02.0 FireWire (IEEE 1394): Texas Instruments TSB82AA2 IEEE-1394b Link Layer Controller (rev 01)
02:02.0 FireWire (IEEE 1394): Texas Instruments TSB82AA2 IEEE-1394b Link Layer Controller (rev 01)

Thanks,
Brent

-- 
Brent Casavant                          All music is folk music.  I ain't
bcasavan@sgi.com                        never heard a horse sing a song.
Silicon Graphics, Inc.                    -- Louis Armstrong



