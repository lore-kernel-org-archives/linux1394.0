Subject: Re: Packet per buffer mode
References: <1042115885.1750.10.camel@jeckle> <20030115104811.A16468@morpheus>
	<1045611851.3828.222.camel@stevek> <20030218213357.A19258@morpheus>
	<1045678213.3828.242.camel@stevek>
	<m3d6lokn9y.fsf@lugabout.jhcloos.org>
	<1045726281.7855.108.camel@kino.dennedy.org>
From: "James H. Cloos Jr." <cloos@jhcloos.com>
In-Reply-To: <1045726281.7855.108.camel@kino.dennedy.org>
Message-ID: <m3smuihfrn.fsf@lugabout.jhcloos.org>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 20 12:15:01 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

>>>>> "Dan" == Dan Dennedy <dan@dennedy.org> writes:

>> Do the products that (will be) support(ing) 1394a connections
>> between hdtv devices send the video uncompressed?
>> If so, that can max out even S3200.

Dan> Would it? HD-SDI is only 1.485Mbps.

1080i @ 30 Hz is 1920x180 pixels, :. 2073600 ppf or 62208000 pps.

If 4:2:2 that is 995328000 bps, if 4:4:4 or RGB24 then 1492992000 bps.

If the overhead is like iec61883 with 8 bits of overhead for each
sample, that would be 1492992000 or 1990656000 bps total.

Hmmm.  Perhaps I was remembering 1080p at something more than 30 Hz as
maxing out S3200.  In any case it should, with audio, pretty much max
out a S1600 link, yes?  

-JimC




