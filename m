From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: Any commitment to support for high-end audio over 1394b?
Message-Id: <20040728225128.6937f182.hugo@hugovil.com>
In-Reply-To: <1091067496.1988.227.camel@localhost.localdomain>
References: <41053910.1070502@controlnet.com>
	<1090887647.1988.203.camel@localhost.localdomain>
	<410664BC.2070006@controlnet.com>
	<1091067496.1988.227.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jul 28 19:52:03 2004
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: mknecht@controlnet.com, dan@dennedy.org

> >     Actually, this is always the hard/slow part of the develop process - 
> > getting hardware into the hands of a developer. I wish there was someone 
> > who could work remotely with my hardware so that they didn't have to 
> > spend the bucks, or talk the company into providing freebies.
> 
> Yeah, I can not make a committment to this. It seems like an expensive
> proprosition with high risk that I would not do it. The only thing I can
> think of is that Hugo will take an interest. He is on a little break at
> the moment. So, you can check his interest and capability when he
> resurfaces.

Hi,

	I checked the website for the device you mention, but I couldn't find anything about what protocols or standards it uses. If it uses the IEC61883 protocol, then supporting this device should be relatively easy, the only problem being the lack of ALSA or JACK support. Just to give you an idea, I'm currently working on a high-end, multi-channel playback/recording Firewire unit I developped, and I'm able to stream and record 8 channels simultaneously, using libiec61883. But I'm doing so using custom made playback and recording applications, not through ALSA or JACK. I don't think I will be able to work on a ALSA or JACK support right now, but I will be more than happy to help you or anyone who would like to do so.

	Hugo.


-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



