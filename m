From: Peter Hurley <peter@hurleysoftware.com>
Date: Fri, 28 Sep 2012 13:05:28 -0400
Subject: Re: [PATCH] firewire: remove global lock around address handlers,
	convert to RCU
Message-ID: <1348851928.2229.3.camel@thor>
References: <1345359002.6089.3.camel@thor>	<20120819122759.30f9981f@stein>
	<1345403610.7706.72.camel@thor>	<20120820030450.7f5bfa37@stein>
	<20120927214436.1da8b8ef@stein>
In-Reply-To: <20120927214436.1da8b8ef@stein>
Content-Language: en-US
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: "linux1394-devel@lists.sourceforge.net" <linux1394-devel@lists.sourceforge.net>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>

On Thu, 2012-09-27 at 15:44 -0400, Stefan Richter wrote:
> Date: Sun, 19 Aug 2012 02:50:02 -0400
> From: Peter Hurley <peter@hurleysoftware.com>
>=20
> Upper-layer handlers for inbound requests were called with a spinlock
> held by firewire-core.  Calling into upper layers with a lower layer
> lock held is generally a bad idea.
[... snip ...]
>=20
> (Changelog rewritten by Stefan R.)
>=20
> Signed-off-by: Peter Hurley <peter@hurleysoftware.com>
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>
> ---
> Peter, are you OK with the new changelog?

Yes, that's ok with me.

Peter Hurley



