From: Ben Collins <bcollins@debian.org>
Subject: Re: question about header size table in ohci1394.c
Message-ID: <20021113220602.GA15354@phunnypharm.org>
References: <1037224573.2799.1539.camel@stevek>
Mime-Version: 1.0
In-Reply-To: <1037224573.2799.1539.camel@stevek>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 13 14:07:04 2002
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Steve Kinneberg <kinnebergsteve@acmsystems.com>
Cc: Linux1394dev <linux1394-devel@lists.sourceforge.net>

On Wed, Nov 13, 2002 at 01:56:13PM -0800, Steve Kinneberg wrote:
> I'm wondering why the entry for TCODE_ISO_DATA is 2 in the array
> hdr_sizes[] when the header size for ISO packets is only 1 quadlet. 
> This code gets compiled out for little endian machines but does affect
> big endian machines.  From what I can tell from the code, it looks as
> though not only is the ISO header byte swapped (which is needed for
> big-endian machines) but so is the first quadlet of the data on
> big-endian machines.  Is this a bug, or could someone explain why the
> first 2 quadlets of ISO data is byte swapped on big endian machines?

I wrote that code. I can't explain it, but I can tell you it works on my
ultrasparc capturing dv.

-- 
Debian     - http://www.debian.org/
Linux 1394 - http://www.linux1394.org/
Subversion - http://subversion.tigris.org/
Deqo       - http://www.deqo.com/



