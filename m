Message-ID: <48B6D1C1.8010801@s5r6.in-berlin.de>
Date: Thu, 28 Aug 2008 18:26:41 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: udev rules for new firewire driver stack
References: <tkrat.3253e0826700753e@s5r6.in-berlin.de>	<1219264297.26135.8.camel@dmoore.corp.google.com>	<48AC8532.3050607@s5r6.in-berlin.de>
	<20080828143807.22935.qmail@stuge.se>
In-Reply-To: <20080828143807.22935.qmail@stuge.se>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Peter Stuge wrote:
> Is there a dvgrab for Juju raw?

Yes, known as dvgrab 2.x and dvgrab 3.x.  (Newest is best.)

There is one open bug which specifically affects dvgrab on Juju (but 
does not affect some other DV grabbers, most notably not Kino):  Dvgrab 
cannot receive more than one or a few frames from VIA VT630x controllers 
if they are OHCI 1.0 controllers.

Dvgrab works on Juju because most libraw1394 based applications do so. 
Exceptions are
   - old programs which use the write/read based first generation
     isochronous API of libraw1394 v1.x, since this API is not provided
     by libraw1394 anymore (and if it were, wouldn't be implemented in
     the Juju backend),
   - programs which require to change the local node's configuration ROM,
     for example Endpoint (libraw1394's API for local ROM manipulation
     has no matching counterpart in Juju),
   - programs which directly access dv1394 or video1394 in addition to
     libraw1394.

The ABI incompatibility of Juju's firewire-core character device 
interface vs. the raw1394 interface is compensated by a libraw1394 
extension written by Kristian Høgsberg when he implemented the new 
drivers, integrated in an enhanced form by Dan Dennedy into libraw1394 v2.
-- 
Stefan Richter
-=====-==--- =--- ===--
http://arcgraph.de/sr/



