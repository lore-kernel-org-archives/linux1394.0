Message-ID: <41B1DEAE.4060301@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: Re: bug in iec61883_plug_get ?
References: <41B1D492.3020807@joow.be> <1102170652.3794.86.camel@kino.dennedy.org>
In-Reply-To: <1102170652.3794.86.camel@kino.dennedy.org>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  4 06:54:01 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Dennedy <dan@dennedy.org>
Cc: linux1394-devel@lists.sourceforge.net

Dan Dennedy wrote:

>On Sat, 2004-12-04 at 15:15 +0000, Pieter Palmers wrote:
>  
>
>>Could it be that there is a bug in plug.c:
>>
>>int
>>iec61883_plug_get(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t 
>>*value)
>>{
>>    quadlet_t temp; /* register value */
>>    int result;
>>   
>>    result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
>>sizeof(temp), &temp);
>>    if (result >= 0)
>>        *value = ntohl(temp); /* endian conversion */
>>    return result;
>>}
>>    
>>
>
>I wrote this function a long time ago where it has lived in libplug1394
>within libavc1394 and never had a problem.
>
>  
>
>>I would think the line
>>    result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
>>sizeof(temp), &temp);
>>should be changed into:
>>    result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
>>sizeof(quadlet_t), &temp);
>>
>>sizeof(temp) equals 65535 on my machine, and my FW device doesn't seem 
>>to accept this value.
>>    
>>
>
>eh? It is perfectly fine to use the sizeof operator with an identifier.
>I just did a printf test, and it yields 4 on my machine. Strange.
>
>  
>
I jumped to conclusions a little too fast, sorry. the problem isn't 
fixed with this change.

Can you comment on the following:

I'm trying to set up a p2p connection to a FW audio device, using the 
following code:
/*-----------------------------------------------*/
            raw1394handle_t tmp_handle;
            nodeid_t controller_node;
            int channel=-1;
            unsigned int bandwidth=1000;
       
            tmp_handle = raw1394_new_handle_on_port(0);
            if (tmp_handle == NULL) {
                    debugPrint (DEBUG_LEVEL_INFO,"failed to get handle\n");
            } else {
                controller_node = raw1394_get_local_id(tmp_handle);
               
                if (iec61883_cmp_make_p2p (tmp_handle, test->getNodeId() 
, controller_node, (unsigned int *)(&channel), bandwidth)) {
                    debugPrint (DEBUG_LEVEL_INFO,"failed to make p2p 
connection\n");
                } else {
                    debugPrint (DEBUG_LEVEL_INFO,"p2p connection 
present: channel %d\n",channel);
                   
                    for ( int i = 0; i < 10; ++i ) {
                        debugPrintShort (DEBUG_LEVEL_INFO, "." );
                        fflush( stdout );
                        sleep( 1 );
                    }
                    debugPrintShort (DEBUG_LEVEL_INFO, "\n" );
                }
               
                if (iec61883_cmp_break_p2p (tmp_handle, 
test->getNodeId() , controller_node, bandwidth)) {
                    debugPrint (DEBUG_LEVEL_INFO,"failed to break p2p 
connection\n");
                }
                raw1394_destroy_handle (tmp_handle);
            }
/*-----------------------------------------------*/


I use this as a test:
/*-----------------------------------------------*/
int
iec61883_cooked_read(raw1394handle_t handle, nodeid_t node, nodeaddr_t addr,
                    size_t length, quadlet_t *buffer)
{
    int retval=0;
    int i;
    struct timespec ts = {0, RETRY_DELAY};
    for (i = 0; i < MAXTRIES; i++) {
        printf("raw1394_read: node %d, addr 0x%012X, length=%X, 
retval=%X\n", node, addr, length,retval);
        retval = raw1394_read (handle, node, addr, length, buffer);
        printf("raw1394_read 2: node %d, addr 0x%012X, length=%X, 
retval=%X\n", node, addr, length,retval);
        if (retval < 0 && errno == EAGAIN)
            nanosleep(&ts, NULL);
        else
            return retval;
    }
    return -1;
}
/*-----------------------------------------------*/

it returns:

/*-----------------------------------------------*/
raw1394_read: node 65473, addr 0x0000F0000220, length=FFFF, retval=4
raw1394_read 2: node 65473, addr 0x0000F0000220, length=FFFF, retval=4
libiec61883 debug: compare  = 0x00001333
libiec61883 debug: swap     = 0x00000F4B
libiec61883 debug: new      = 0x00001333
libiec61883 debug: IRM bandwidth value: 318 Mbits/sec
raw1394_read: node 65473, addr 0x0000F0000224, length=FFFF, retval=4
raw1394_read 2: node 65473, addr 0x0000F0000224, length=FFFF, retval=4
libiec61883 debug: successfully allocated channel 0
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
libiec61883 warning: Failed to get the oMPR plug for node 0. 0001
raw1394_read: node 65473, addr 0x0000F0000224, length=FFFF, retval=4
raw1394_read 2: node 65473, addr 0x0000F0000224, length=FFFF, retval=4
raw1394_read: node 65473, addr 0x0000F0000228, length=FFFF, retval=4
raw1394_read 2: node 65473, addr 0x0000F0000228, length=FFFF, retval=4
DEBUG ieee1394service.cpp discoveryDevices 193: failed to make p2p 
connection
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read: node 0, addr 0x0000F0000900, length=FFFF, retval=4
raw1394_read 2: node 0, addr 0x0000F0000900, length=FFFF, retval=4
libiec61883 error: Failed to get the oMPR value for node 0.
DEBUG ieee1394service.cpp discoveryDevices 206: failed to break p2p 
connection
/*-----------------------------------------------*/





