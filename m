Message-ID: <6C619789D6357C40AF45D739DF78FAAA35BD51@vwagwox00008.vw.vwg>
From: "Girndt, Lars (K-EFE)" <lars.girndt@volkswagen.de>
Subject: Allocating isochronous channel
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Fri Feb  4 06:38:41 2005
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "'linux1394-devel@lists.sourceforge.net'" <linux1394-devel@lists.sourceforge.net>

Hello,

I'm investigating real-time communication with firewire for my diploma
thesis. At the moment i'm trying to setup an isochronous channel. I already
know, that i have to query the irm with read and lock to aquire a channel. 

Are there already any api calls implemented to allocate a channel or do i
have to do it by myself? And in the latter case: i've already tried this by
calling

hpsb_read(host,host->irm_id,generation, CSR_CHANNELS_AVAILABLE_HI,
		    &val,sizeof(quadlet_t));

but somehow it ain't work. Could you explain me, what i have done wrong?

With regards,

Lars Girndt

----

Lars Girndt
Volkswagen AG
Electronic Research



