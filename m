Date: Sun, 9 Oct 2016 12:32:29 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: Changes to the FireWire kernel drivers in Linux 4.4...4.8
Message-ID: <20161009123229.41792b37@kant>
In-Reply-To: <45b333ca-337b-f568-981c-507ee18755cf@sakamocchi.jp>
References: <20160922150518.3db48a6f@kant>
	<45b333ca-337b-f568-981c-507ee18755cf@sakamocchi.jp>
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Cc: linux1394-devel@lists.sourceforge.net, linux1394-user@lists.sourceforge.net

On Sep 23 Takashi Sakamoto wrote:
> On Sep 22 2016 22:05, Stefan Richter wrote:
> > Linux 4.4 (10 January 2016)
[...]
> > snd-firewire-lib
> >   - numerous changes for additional device driver support
> >   - Handle "unexpected protocol" error with some BeBoB devices, e.g.
> >     M-Audio FireWire 1814.  
> 
> This is for a regression which comes from a series of work to
> restructure firewire-lib. So it's not newly added.
> 
> The restructuring is done by an idea to split 'data block processing'
> layer from 'isochronous packet processing' layer. This is needed to
> integrate firewire-digi00x/firewire-tascam because models which
> supported by these new drivers are not compliant to IEC 61883-6.
> 
> You can see information about a part of protocols which the models use
> in below web-pages:
> http://subversion.ffado.org/wiki/digi003rack
> http://subversion.ffado.org/wiki/Tascam/FW-1804
> 
> This is aim of the 'numerous changes'.

Thanks for the explanations.  I edited the changelog at
ieee1394.wiki.kernel.org accordingly.
-- 
Stefan Richter
-======----- =-=- -=--=
http://arcgraph.de/sr/



