Subject: Re: Allocating isochronous channel
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <6C619789D6357C40AF45D739DF78FAAA35BD51@vwagwox00008.vw.vwg>
References: <6C619789D6357C40AF45D739DF78FAAA35BD51@vwagwox00008.vw.vwg>
Message-Id: <1107528087.13371.17.camel@kino.dennedy.org>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  4 06:48:26 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Girndt, Lars (K-EFE)" <lars.girndt@volkswagen.de>
Cc: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

On Fri, 2005-02-04 at 15:37 +0100, Girndt, Lars (K-EFE) wrote:
> Hello,
> 
> I'm investigating real-time communication with firewire for my diploma
> thesis. At the moment i'm trying to setup an isochronous channel. I already
> know, that i have to query the irm with read and lock to aquire a channel. 
> 
> Are there already any api calls implemented to allocate a channel or do i
> have to do it by myself? And in the latter case: i've already tried this by
> calling

There is an API call in userspace in libiec61883 in our Subversion.
While a first release is not officially available, it is quite strong
already. See the function iec61883_channel_modify() in:
http://www.linux1394.org/viewcvs/libiec61883/trunk/src/cmp.c?view=auto

> hpsb_read(host,host->irm_id,generation, CSR_CHANNELS_AVAILABLE_HI,
> 		    &val,sizeof(quadlet_t));
> 
> but somehow it ain't work. Could you explain me, what i have done wrong?

You need to add CSR_CHANNELS_AVAILABLE_HI to the constant
CSR_REGISTER_BASE.





