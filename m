Message-ID: <27dd34e60812291103g76b15d09v3d0ac042d3b6c4ba@mail.gmail.com>
Date: Mon, 29 Dec 2008 11:03:56 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: Iterating the FFADO iso handlers on Juju
In-Reply-To: <494A03BD.7000700@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20081210223752.GU2348@ltw.loris.tv>
	<27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>
	<20081211113046.GV2348@ltw.loris.tv>
	<494113C3.4010208@s5r6.in-berlin.de>
	<20081212002137.GY2348@ltw.loris.tv>
	<27dd34e60812172125l3f36626ch3348adeae63f64ff@mail.gmail.com>
	<494A03BD.7000700@s5r6.in-berlin.de>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On Thu, Dec 18, 2008 at 12:03 AM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> Dan Dennedy wrote:
>> On Thu, Dec 11, 2008 at 4:21 PM, Adrian Knoth <adi@drcomp.erfurt.thur.de> wrote:
>>> During the last hours, I've never seen an event in ffado. poll returns,
>>> but the revents are always 0, so no iteration starts.
> ...
>> would it be beneficial
>> to add a raw1394_get_iso_fd() that would return the handle->iso.fd on
>> firewire, since that has worked for you?
>
> iso_init() adds iso.fd to the epoll_fd.

and? You are saying it should work, but something is not. He said
polling the iso.fd does work. This is called a compromise. Otherwise,
adoption of new firewire remains dismal as it fails regression tests
wholesale in key usage/application areas. Or, we can stick with
ieee1394 and keep telling folks they need to manually fix read/write
on /dev/null.

Well, Adrian, this is my decision, so please let me know. It should be
easy for you to stab a function in there to get at that fd, even it is
hardwired to firewire, to run some tests. If it works, I can get this
new lib released.

-- 
+-DRD-+



