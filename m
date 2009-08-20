Date: Thu, 20 Aug 2009 10:26:09 -0700
From: Kenneth Porter <shiva@sewingwitch.com>
Subject: Re: linux1394.org
Message-ID: <69D52B8178615FE483404F6F@[10.0.0.199]>
In-Reply-To: <4A8D76F4.1010809@s5r6.in-berlin.de>
References: <20090804155426.GV10404@ltw.loris.tv>
	<9A3C6C675A5C783E9251E0BE@[10.0.0.199]>
	<4A8D76F4.1010809@s5r6.in-berlin.de>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

--On Thursday, August 20, 2009 7:16 PM +0200 Stefan Richter 
<stefanr@s5r6.in-berlin.de> wrote:

> As you can see in Dan's gitweb, a libraw1394.sgml with a
>      <subtitle>version 1.2.0</subtitle>
> is either most recent or at most two commits behind:
> http://dennedy.org/cgi-bin/gitweb.cgi?p=dennedy.org/libraw1394.git;a=hist
> ory;f=doc/libraw1394.sgml
> So CentOS' libraw1394.sgml should be good to get started.

Thanks, I'm reading through the introductory matter and it looks 
straightforward so far.

My Windows code is doing async writes to my devices and has a callback loop 
set up to service async writes coming from the devices. I'm looking at 
what's in libraw1394 that will supply that functionality.

> Also look at the inline documentation in
> /usr/include/libraw1394/raw1394.h as a function reference.
> libraw1394.sgml is not 100% in sync with the latest API changes.  It
> doesn't contain raw1394_read_cycle_timer yet, and maybe other minor
> updates.

Sounds good. Once I'm familiar with an API I tend to reference headers 
rather than documentation, and then dig into source code to resolve any 
further ambiguities. I see the documentation more as a way to understand 
the high-level intent rather than the details.



