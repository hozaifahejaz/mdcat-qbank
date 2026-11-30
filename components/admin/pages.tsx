"use client";

import AdminFrame from "@/components/admin/AdminFrame";
import Bank from "@/components/admin/Bank";
import Overview from "@/components/admin/Overview";
import Questions from "@/components/admin/Questions";
import Reports from "@/components/admin/Reports";
import Tickets from "@/components/admin/Tickets";
import Users from "@/components/admin/Users";
import Visitors from "@/components/admin/Visitors";
import Waitlist from "@/components/admin/Waitlist";
import Payments from "@/components/admin/Payments";
import RevealScreen from "@/components/screens/RevealScreen";
import TestAsStudent from "@/components/admin/TestAsStudent";

/* One per /admin route, so the (server) page files don't pass functions to client components. */
export const OverviewPage = () => <AdminFrame active="/admin">{(user) => <Overview user={user} />}</AdminFrame>;
export const QuestionsPage = () => <AdminFrame active="/admin/questions">{(user) => <Questions user={user} />}</AdminFrame>;
export const UsersPage = () => <AdminFrame active="/admin/users" adminOnly>{(user) => <Users user={user} />}</AdminFrame>;
export const VisitorsPage = () => <AdminFrame active="/admin/visitors" adminOnly>{() => <Visitors />}</AdminFrame>;
export const TestPage = () => <AdminFrame active="/admin/test" adminOnly>{(user) => <TestAsStudent user={user} />}</AdminFrame>;
export const RevealPage = () => <AdminFrame active="/admin/reveal" adminOnly>{() => <RevealScreen />}</AdminFrame>;
export const ReportsPage = () => <AdminFrame active="/admin/reports" reviewerOnly>{() => <Reports />}</AdminFrame>;
export const WaitlistPage = () => <AdminFrame active="/admin/waitlist" adminOnly>{() => <Waitlist />}</AdminFrame>;
export const BankPage = () => <AdminFrame active="/admin/bank">{(user) => <Bank user={user} />}</AdminFrame>;
export const TicketsPage = () => <AdminFrame active="/admin/tickets" adminOnly>{(user) => <Tickets user={user} />}</AdminFrame>;
export const PaymentsPage = () => <AdminFrame active="/admin/payments" adminOnly>{() => <Payments />}</AdminFrame>;
