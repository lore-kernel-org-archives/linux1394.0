From: Gerald Britton <gbritton@doomcom.org>
Subject: Re: capturing Motorola DCT-6200 cable box?
Message-ID: <20050110145841.GA1922@fog.sekrit.org>
References: <41E0C340.9000802@comcast.net> <20050109184936.GA23018@fog.sekrit.org> <41E28C6B.6040407@comcast.net>
Mime-Version: 1.0
In-Reply-To: <41E28C6B.6040407@comcast.net>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jan 10 06:59:08 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kyle Davenport <kdavenpo@comcast.net>
Cc: kino-dev@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

On Mon, Jan 10, 2005 at 08:08:43AM -0600, Kyle Davenport wrote:
> That's curious since these people seem to have it working: 
> http://www.avsforum.com/avs-vb/showthread.php?s=ed37ae33fce55e638863c85df9c33da6&postid=3303967&highlight=ddr1394#post3303967
> 
> I am also using a modified ddr1394 (changed both vendor-id and model-id)
> 
> Using their procedure tho, I still get "Could not find any AV/C devices 
> on the 1394 bus." from dvcont (libavc1394 CVS)

If i'm remembering correctly, I modified it to remove the AV/C detection code
and just assume it's there.  I'll look around this evening and see if i still
have the code sitting around.  It's been about 6 months since I tried and
I've reinstalled my laptop since then.

> And at that point ddr1394 will pop up with "subunit type 0x06 not supported"
> 
> What's especially irritating is that out of hundreds of attempts, it 
> recorded a few seconds and then a minute once.
> 
> I tried to check out mpg1394grab but the link gives me permission denied.

You may be able to use the stuff in here to do the mpeg capture:

http://www.linux1394.org/viewcvs/libiec61883/trunk/

				-- Gerald




