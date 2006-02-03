From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: per-device raw1394 interface?
Message-ID: <20060204040015.GC22002@conscoop.ottawa.on.ca>
References: <1138627419.20521.102.camel@localhost> <43DE5D7F.1080005@s5r6.in-berlin.de> <1138647258.20521.115.camel@localhost> <43DE75D0.3050105@s5r6.in-berlin.de>
Mime-Version: 1.0
In-Reply-To: <43DE75D0.3050105@s5r6.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  3 20:04:01 2006
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: Johannes Berg <johannes@sipsolutions.net>, linux1394-devel@lists.sourceforge.net

On Mon, Jan 30, 2006 at 09:23:44PM +0100, Stefan Richter wrote:

> >Don't think so, since the kernel still has to verify GUIDs after bus
> >changes, if you want to be secure against malicious users, otherwise a
> >user could keep a device open and wait for a bus reset...
> 
> This seems to be a problem indeed. There are perhaps ways to solve this 
> but I don't know if compatibility at the kernel<->library interface 
> might suffer and how complicated that interface might become.

I think we can still work something out using the generation field.
I'll think this through when I resume work on the raw1394 changes.
I'm not sure when that will be - I've been busy.

I originally proposed doing it by bus/device since that's the easiest
thing to implement by far.  But GUID is possible and I'll consider that
if necessary.

Stefan's explained everything else in my proposal pretty well so I'll
leave it at that :)

Cheers,
Jody




