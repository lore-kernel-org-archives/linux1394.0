Subject: Re: rawiso update & documentation
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20021028171708.B21887@morpheus>
References: <20021025233437.A15431@morpheus> <3DBDAF87.6090606@keyww.com> 
	<20021028171708.B21887@morpheus>
Message-Id: <1035847987.729.56.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Oct 28 15:40:03 2002
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Travis Griggs <tgriggs@keyww.com>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Mon, 2002-10-28 at 17:17, Dan Maas wrote:
> > 3) This is a very naive question. And it may just invalidate the only 
> > dumb question is the unasked one... but i gotta know. These cards I'm 
> > using have three physical connectors. From an API point of view, do 
> > these map to ports? Are the port numbers dynamic or hard coded to their 
> > position? Just trying to figure out how to associate the API with what 
> > the actual interface the card presents is.
> 
> I *think* all ports are identical from libraw's point of view, since
> they are all on the same bus. Multiple ports would be for choosing
> between more than one 1394 card. (maybe a libraw expert can explain...)
> 
Heh, this can get really confusing. You can basically think of a host
adapter with multiple physical connectors as having a builtin hub.
Please do not refer to them as ports. In IEEE 1394 terms, and so with
libraw1394, a port refers to an individual host adapter. You might be
inclined to call them "plugs," but once again there is a conflict. Spec.
IEC 61883 defines plugs as register addresses for managing isochronous
interconnections (see libavc1394/libplug1394). Therefore, I sometimes
refer to the physical connector as a "jack."






