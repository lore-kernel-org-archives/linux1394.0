Subject: Re: New patch for libiec61883 (resources alloc + bug-fixing +
	cleaning)
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20040712223642.5c1d8ced.hugo@hugovil.com>
References: <20040702221946.0cd72a5f.hugo@hugovil.com>
	 <1088869586.1532.18.camel@arch.dennedy.org>
	 <20040703194928.310c3389.hugo@hugovil.com>
	 <1089592986.11728.8.camel@localhost.localdomain>
	 <20040712223642.5c1d8ced.hugo@hugovil.com>
Message-Id: <1089717439.11734.67.camel@localhost.localdomain>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 13 04:18:06 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Hugo Villeneuve <hugo@hugovil.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2004-07-12 at 22:36, Hugo Villeneuve wrote:

> I was seeing libiec61883 as a mean of hiding all the complexity of
> plugs management from the user, since you told me that the library was
> meant to be very simple to use. 

Simple and limited are two different things that sometimes coincide :-)

> Apart from a diagnostic application, I don't see any other type of
> application that would need direct access to the plugs. Maybe this
> type of application can be realized by simply using some private
> header files from libiec61883, since the person wanting to access
> directly plugs registers must have a basic knowledge of their
> functionality anyway?

Yes, that is possible. By keeping it private for now, we can not concern
ourselves with the public interface, and we can wait and see if there is
a demand otherwise.

> Still on the subject of public/private, there are some structures which are not necessary to have in the public interface, like 
> iec61883_fraction and iec61883_cip. One way to keep these private, as
> well as the iec61883_amdtp structure, would be to have initialization
> functions like this (amdtp example):

I was thinking the exact same thing. So, we should do that. I see two
big tasks remaining: the local plugs implementation and this. Let's
split them. Which do you want?





