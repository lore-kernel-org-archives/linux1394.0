Subject: Re: CSR1212 Image generation
From: Steve Kinneberg <kinnebergsteve@acmsystems.com>
In-Reply-To: <1056995385.26642.7946.camel@stevek>
References: <200306301023.58702.fgretief@sun.ac.za> 
	<1056995385.26642.7946.camel@stevek>
Message-Id: <1057079641.6044.8042.camel@stevek>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul  1 10:15:04 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Mon, 2003-06-30 at 10:49, Steve Kinneberg wrote:
> Francois,
> I'm in the process of redoing the generate and parse routines to deal
> with the Extended ROM functionality.  Something that I hadn't thought of
> until last week is that there may need to be multiple Extended ROMs.  An

I've committed my changes.

The generated image is in the linked list of struct
csr1212_csr_rom_cache's.

-- 
Steve Kinneberg
ACM Systems
3034 Gold Canal Drive
Rancho Cordova, CA  95670
Phone: (916) 463-7987
Email: kinnebergsteve at acmsystems dot com




