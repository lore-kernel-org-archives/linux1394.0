Message-ID: <43B2B6BF.1000009@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: malloc/free in ISO packet iterator
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Dec 28 08:02:01 2005
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

I don't think it is a good idea to include malloc/free inside a timing 
critical callback like _raw1394_iso_recv_packets.
In my application I give realtime privileges to the thread doing 
raw1394_loop_iterate and therefore this callback runs with realtime 
privileges. Functions like malloc etc are not realtime safe.

The offending code (iso.c:454)
static int _raw1394_iso_recv_packets(raw1394handle_t handle)
{
<...>
    /* ask the kernel to fill an array with packet info structs */
    packets.n_packets = stat->n_packets;
    packets.infos = malloc(packets.n_packets * sizeof(struct 
raw1394_iso_packet_info));

<...>
out_free:
    free(packets.infos);
<...>


Any thoughts?

Pieter



