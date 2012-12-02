Date: Sun, 2 Dec 2012 16:40:57 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
Subject: Re: [PATCH 2/3] staging/fwserial: Limit tx/rx to 1394-2008 spec
	maximum
Message-ID: <20121202164057.180d539c@stein>
In-Reply-To: <1354458065.2531.146.camel@thor>
References: <1354132284-3268-1-git-send-email-peter@hurleysoftware.com>
	<1354132284-3268-3-git-send-email-peter@hurleysoftware.com>
	<20121201152742.5a75dc71@stein> <1354378232.2531.65.camel@thor>
	<20121202135355.63ca7192@stein> <1354458065.2531.146.camel@thor>
Mime-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Peter Hurley <peter@hurleysoftware.com>
Cc: linux1394-devel@lists.sourceforge.net

On Dec 02 Peter Hurley wrote:
> On Sun, 2012-12-02 at 13:53 +0100, Stefan Richter wrote:
> > static int fwserial_add_peer(struct fw_serial *serial, struct fw_unit *unit)
> > [...]
> > 	peer->max_payload = 2 << min3(/* IEEE 1394-2008 table 8-8 */
> > 				      parent->max_rec,
> > 				      /* IEEE 1394-2008 tables 6-4, 16-18 */
> > 				      parent->max_speed + 8, 11U);
> 
> Although this is functionally equivalent, I personally find this style
> more obtuse (no offense intended). If it's ok with you, I'd like to
> leave this one as is.

Sure, it's OK with me.
-- 
Stefan Richter
-=====-===-- ==-- ---=-
http://arcgraph.de/sr/



