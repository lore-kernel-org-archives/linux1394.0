Message-ID: <41B1D492.3020807@joow.be>
From: Pieter Palmers <pieterp@joow.be>
MIME-Version: 1.0
Subject: bug in iec61883_plug_get ?
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Dec  4 06:11:02 2004
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: ddennedy@users.sourceforge.net, linux1394-devel@lists.sourceforge.net

Could it be that there is a bug in plug.c:

int
iec61883_plug_get(raw1394handle_t h, nodeid_t n, nodeaddr_t a, quadlet_t 
*value)
{
    quadlet_t temp; /* register value */
    int result;
   
    result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
sizeof(temp), &temp);
    if (result >= 0)
        *value = ntohl(temp); /* endian conversion */
    return result;
}


I would think the line
    result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
sizeof(temp), &temp);
should be changed into:
    result = iec61883_cooked_read( h, n, CSR_REGISTER_BASE + a, 
sizeof(quadlet_t), &temp);

sizeof(temp) equals 65535 on my machine, and my FW device doesn't seem 
to accept this value.

Greets,

Pieter Palmers
FreeBoB developer
freebob.sourceforge.net



