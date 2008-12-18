Message-ID: <494A03BD.7000700@s5r6.in-berlin.de>
Date: Thu, 18 Dec 2008 09:03:09 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: Iterating the FFADO iso handlers on Juju
References: <20081210223752.GU2348@ltw.loris.tv>	
	<27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>	
	<20081211113046.GV2348@ltw.loris.tv>	
	<494113C3.4010208@s5r6.in-berlin.de>	
	<20081212002137.GY2348@ltw.loris.tv>
	<27dd34e60812172125l3f36626ch3348adeae63f64ff@mail.gmail.com>
In-Reply-To: <27dd34e60812172125l3f36626ch3348adeae63f64ff@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

Dan Dennedy wrote:
> On Thu, Dec 11, 2008 at 4:21 PM, Adrian Knoth <adi@drcomp.erfurt.thur.de> wrote:
>> During the last hours, I've never seen an event in ffado. poll returns,
>> but the revents are always 0, so no iteration starts.
...
> would it be beneficial
> to add a raw1394_get_iso_fd() that would return the handle->iso.fd on
> firewire, since that has worked for you?

iso_init() adds iso.fd to the epoll_fd.

Adrian, you have CONFIG_EPOLL=y in your kernel .config, don't you?
(It is only a visible configuration switch if CONFIG_EMBEDDED alias
"Configure standard kernel features (for small systems)" is enabled,
otherwise CONFIG_EPOLL is always on.)  Well, I suppose there would be an
error in the strace log if epoll wasn't enabled.
-- 
Stefan Richter
-=====-==--- ==-- =--=-
http://arcgraph.de/sr/



