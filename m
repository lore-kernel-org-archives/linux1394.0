Subject: Re: setting the port
References: <3E2DAA3E.90401@keyww.com> <20030121234905.B2299@morpheus>
From: Kristian Hogsberg <hogsberg@users.sourceforge.net>
In-Reply-To: <20030121234905.B2299@morpheus>
Message-ID: <m3el75ffg1.fsf@localhost.localdomain>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jan 22 06:06:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: Travis Griggs <tgriggs@keyww.com>, Linux1394 <linux1394-devel@lists.sourceforge.net>

Dan Maas <dmaas@maasdigital.com> writes:

> * Travis Griggs (tgriggs@keyww.com) wrote:
> >      do
> >      {
> >        if(raw1394_get_port_info(isoEjectionHandle, NULL, 0) < 0)
> >       {
> >            perror("raw1394_get_port_info");
> >            return ERROR;
> >        }
> >          raw1394_set_port(isoEjectionHandle, 0);
> >      } while (errno == ESTALE);
> 
> I think you can safely change the last line to
> while(errno == ESTALE || errno == EINTR);
> 
> > If I understand this correctly, it gets the port info and makes sure 
> > that that is simply possible. It doesn't actually do anything with the 
> > info. Does it change the state of the passed handle at all?
> 
> raw1394_set_port() DOES change the state of the handle - it associates
> the handle with a particular 1394 card. Before set_port() you won't be
> able to do anything with the handle.
> 
> > And if an ESTALE occurs, it'll try it all again. ESTALE, that would
> > occur if a bus reset took place... when? Between the get_port_info
> > and the set_port? If the get_port_info fails for any reason, we of
> > course bail. Now I'm presented with the need to also make it deal
> > with EINTR.
> 
> I am not 100% familiar with this part of the raw1394 library, but your
> description sounds correct. I assume there is a good reason that
> get_port_info and set_port need to be atomic with respect to bus
> resets. Hence the loop around ESTALE. 

No, it isn't to protect against bus resets, it is to protect against
hotplugging of IEEE1394 controllers (mainly cardbus).  The intention
is that you call get_port_info to learn what controllers are available
(and no, this call doesn't change any kernel state), and based on that
information decide which one you want to use.  When you call set_port,
to select a controller, you want to be sure the configuration is
consistent with what you got when you called get_port_info, or you
might choose the wrong controller.  For example, you may have decided
to use controller #4, but when you call set_port, controller #1 has
been unplugged, and you end up using the wrong controller or getting
EINVAL.

Kristian




