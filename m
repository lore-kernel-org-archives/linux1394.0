From: Hugo Villeneuve <hugo@hugovil.com>
Subject: Re: New patch for libiec61883 (resources alloc + bug-fixing + cleaning)
In-reply-to: <1089592986.11728.8.camel@localhost.localdomain>
Message-id: <20040712223642.5c1d8ced.hugo@hugovil.com>
MIME-version: 1.0
References: <20040702221946.0cd72a5f.hugo@hugovil.com>
 <1088869586.1532.18.camel@arch.dennedy.org>
 <20040703194928.310c3389.hugo@hugovil.com>
 <1089592986.11728.8.camel@localhost.localdomain>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 12 19:38:29 2004
Content-type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

Hi,

> The patch is tested and committed.

Great.

> I noticed that the entire plug
> interface is privatized, and I am not sure we want to do that. I think
> some applications may want to access plugs without using connection
> management procedures. For example, I have a diagnostic utility that
> reports on all the plugs on every node on the bus. OTOH, I did not like
> exposing the endian-sensitive structs in the public interface.
> Maybe there should be functions with many params to register plugs, and
> separate accessor functions to each member when supplied an opaque
> pointer to a plug struct.

I was seeing libiec61883 as a mean of hiding all the complexity of plugs management from the user, since you told me that the library was meant to be very simple to use. Apart from a diagnostic application, I don't see any other type of application that would need direct access to the plugs. Maybe this type of application can be realized by simply using some private header files from libiec61883, since the person wanting to access directly plugs registers must have a basic knowledge of their functionality anyway?

Still on the subject of public/private, there are some structures which are not necessary to have in the public interface, like 
iec61883_fraction and iec61883_cip. One way to keep these private, as well as the iec61883_amdtp structure, would be to have initialization functions like this (amdtp example):

-----------------------
iec61883_amdtp_xmit_init(raw1394handle_t handle, int rate, int format, int mode,
                         int dimension, iec61883_amdtp_xmit_t get_data,
                         void *callback_data)

int
iec61883_amdtp_recv_init(raw1394handle_t handle, iec61883_amdtp_recv_t put_data,
                         void *callback_data)
------------------------

And into each of these initialization functions, we could allocate memory for a new
iec61883_amdtp structure and fill it with the init function parameters. The iec61883_amdtp structure and all it's related internal structures (iec61883_fraction, iec61883_cip, etc.) would remain private. Of course there should be some kind of function to close the transmission and free the memory. Maybe this can be done simply in a stop function.

	Let me know what you are thinking of all that. Hugo.



-- 
------------------
 Hugo Villeneuve

 hugo@hugovil.com
 www.hugovil.com
------------------



