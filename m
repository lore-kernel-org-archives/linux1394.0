Subject: Re: Root node
From: Dan Dennedy <dan@dennedy.org>
In-Reply-To: <20030807094552.GA17715@localhost>
References: <20030807094552.GA17715@localhost>
Message-Id: <1060263068.8361.11.camel@dan>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Aug  7 06:32:13 2003
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Arne Caspari <arnem@informatik.uni-bremen.de>
Cc: linux1394 devel <linux1394-devel@lists.sourceforge.net>

On Thu, 2003-08-07 at 05:45, Arne Caspari wrote:
> Hello!
> 
> I know there was some discussion about how the root node on the bus is determined. 
> I spent some time trying different (DCAM) cameras with linux and always get the 
> problem that the camera or a dump firewire hub are going to be the root node. 
> 
> I remember that some time ago, there was a parameter "attempt_root" for the 
> ohci1394 module, but it seems to be disappeared. 

It was removed because it was just a hack anyway. Root selection should
be working very reliable now as of Rev 967. There were other times when
the module param was removed when it was not working well. Please let us
know if you are already using Rev 967 or later.

> Is there a way to tweak ohci1394 to get a better handling of the root node? 

For my libdc1394 applications, I have added a root check inspired by
OpenH.323/pwlib's libdc1394 support. However, I took it one step
further, by looping X retry times and issuing a bus reset. It has been
working rather well. This routine assumes you are only interested in the
first camera found:

#define MAX_PORTS 4
#define MAX_TRIES 5
static int resetdc1394(void)
{
        int numPorts = MAX_PORTS;
        raw1394handle_t handles[MAX_PORTS];
        int numNodes;
        nodeid_t *camera_nodes;
        struct raw1394_portinfo ports[MAX_PORTS];
        int i, p;
                                                                                
        handles[0] = raw1394_new_handle();
    if (handles[0] == NULL)
        return 0;
                                                                                
        numPorts = raw1394_get_port_info(handles[0], ports, numPorts);
        raw1394_destroy_handle(handles[0]);
        handles[0] = NULL;
                                                                                
        for (i = 0; i < MAX_TRIES; i++)
        {
                for (p = 0; p < numPorts; p++)
                {
                        int numCameras = 0;
                                                                                
                        handles[p] = dc1394_create_handle(p);
                        if (handles[p] == NULL)
                                return 0;
                                                                                
                        camera_nodes = dc1394_get_camera_nodes(handles[p], &numCameras, 1);
                        // exit loop on first camera
                        if (numCameras > 0)
                                break;
                }
                                                                                
                // if camera found
                if (p < numPorts)
                {
                        numNodes = raw1394_get_nodecount(handles[p]);
                        // if not root node
                        if (camera_nodes[0] < numNodes-1)
                                break;
                        raw1394_reset_bus(handles[p]);
                        sleep (1);
                }
                else
                        break;
        }
        if (i == MAX_TRIES)
                return 0;
                                                                                
        return 1;
}





