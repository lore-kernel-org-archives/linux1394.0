Message-ID: <4814B89D.5070808@s5r6.in-berlin.de>
Date: Sun, 27 Apr 2008 19:32:13 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Fwd: [Bug 444354] New: segfault in dvgrab [solved]
References: <bug-444354-194327@bugzilla.redhat.com>
In-Reply-To: <bug-444354-194327@bugzilla.redhat.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: Dan Dennedy <dan@dennedy.org>

For the list to know:

bugzilla@redhat.com wrote:
> Please do not reply directly to this email. All additional
> comments should be made in the comments box of this bug report.
> 
> 
> 
> 
> https://bugzilla.redhat.com/show_bug.cgi?id=444354
> 
>            Summary: segfault in dvgrab [solved]
>            Product: Fedora
>            Version: rawhide
>           Platform: All
>         OS/Version: Linux
>             Status: NEW
>           Severity: low
>           Priority: low
>          Component: libraw1394
>         AssignedTo: jwilson@redhat.com
>         ReportedBy: mladen.kuntner@triera.net
>          QAContact: extras-qa@fedoraproject.org
>                 CC: stefan-r-rhbz@s5r6.in-berlin.de
> 
> 
> Description of problem:
> dvgrab is segfaulting
> 
> Version-Release number of selected component (if applicable):
> 
> 
> How reproducible:
> always
> 
> Steps to Reproduce:
> 1. dvgrab -d 2 test
> 2. segfault
> 3.
>   
> Actual results:
> segfault
> 
> Expected results:
> no segfault
> 
> Additional info:
> There is iso_init in libraw1394-juju.patch
> There is a line:
>   handle->iso.max_packet_size = round_to_power_of_two(max_packet_size);
> and there is a line:
>  handle->iso.buffer =
>    mmap(NULL, buf_packets * max_packet_size,
>    prot, MAP_SHARED, handle->iso.fd, 0);
> 
> If we replace max_packet_size with round_to_power_of_two(max_packet_size)
> in mmap call there is no segfault.
> 
> Can somebody verify that this is correct?
> 
> Thanks
> 


-- 
Stefan Richter
-=====-==--- -=-- ==-==
http://arcgraph.de/sr/



