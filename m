From: Erik Andersen <andersen@codepoet.org>
Subject: sbp2 and bad sectors don't mix
Message-ID: <20030425053053.GA20202@codepoet.org>
Reply-To: andersen@codepoet.org
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Apr 24 22:31:07 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

I have an old 2 GB IDE drive that I know has some bad physical
sectors on it.  I keep it around since it is good for testing
error handling.  Well I stuck it into a firewire box this evening
and was doing a plain old 'dd', and the instant it hit a bad
sector, the kernel crashed dead dead dead.  I had been in X at
the time and after rebooting, nothing was in the syslog.  Bummer.

So I hooked up a serial cable and repeated the experiment, and
got this oops.  I am using the latest linux-2.4 branh of the 1394 
code, which I last updated on Monday.

Any ideas?

ksymoops 2.4.8 on i686 2.4.21-rc1-erik.  Options used
     -V (default)
     -k /proc/ksyms (default)
     -l /proc/modules (default)
     -o /lib/modules/2.4.21-rc1-erik/ (default)
     -m /boot/System.map-2.4.21-rc1-erik (specified)

Unable to handle kernel NULL pointer dereference at virtual address 00000000                                    
00000000                                                                                                        
*pde = 106e4067                                                                                                 
Oops: 0000                                                                                                      
CPU:    0                                                                                                       
EIP:    0010:[<00000000>]    Not tainted                                                                        
Using defaults from ksymoops -t elf32-i386 -a i386
EFLAGS: 00013046                                                                                                
eax: 00000000   ebx: ce66b600   ecx: ca002000   edx: cf7e59c0                                                   
esi: 00000000   edi: 00000003   ebp: c0389ee0   esp: c0389ec8                                                   
ds: 0018   es: 0018   ss: 0018                                                                                  
Process swapper (pid: 0, stackpage=c0389000)                                                                    
Stack: e289b17c ce66b600 ce66b600 00003282 c0389f2c cf7e59c0 c0389ef8 e289a8cf                                  
       ce66b600 00000003 ce66b600 e289a8a0 c0389f34 c011effd ce66b600 c03ac040                                  
       00000000 00000000 00000000 00000001 00000000 c0389f90 20000001 00003046                                  
Call Trace:    [<e289b17c>] [<e289a8cf>] [<e289a8a0>] [<c011effd>] [<c011bf9c>]                                 
  [<c011beb9>] [<c011bc8b>] [<c0109eae>] [<c010c168>] [<c0106e46>] [<c0112b95>]                                 
  [<c0112aa0>] [<c0105000>] [<c0106eb7>] [<c010502a>]                                                           
Code:  Bad EIP value.                                                                                           


>>EIP; 00000000 Before first symbol

>>ebx; ce66b600 <_end+e2876c8/22488128>
>>ecx; ca002000 <_end+9c1e0c8/22488128>
>>edx; cf7e59c0 <_end+f401a88/22488128>
>>ebp; c0389ee0 <init_task_union+1ee0/2000>
>>esp; c0389ec8 <init_task_union+1ec8/2000>

Trace; e289b17c <[scsi_mod]scsi_abort+ec/180>
Trace; e289a8cf <[scsi_mod]scsi_old_times_out+2f/100>
Trace; e289a8a0 <[scsi_mod]scsi_old_times_out+0/100>
Trace; c011effd <timer_bh+25d/380>
Trace; c011bf9c <bh_action+1c/50>
Trace; c011beb9 <tasklet_hi_action+49/80>
Trace; c011bc8b <do_softirq+4b/a0>
Trace; c0109eae <do_IRQ+9e/b0>
Trace; c010c168 <call_do_IRQ+5/d>
Trace; c0106e46 <default_idle+26/30>
Trace; c0112b95 <apm_cpu_idle+f5/130>
Trace; c0112aa0 <apm_cpu_idle+0/130>
Trace; c0105000 <_stext+0/0>
Trace; c0106eb7 <cpu_idle+37/60>
Trace; c010502a <rest_init+2a/30>

 <0>Kernel panic: Aiee, killing interrupt handler!                                                              

 -Erik

--
Erik B. Andersen             http://codepoet-consulting.com/
--This message was written using 73% post-consumer electrons--



